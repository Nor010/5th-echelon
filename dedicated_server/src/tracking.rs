//! Implements the `TrackingProtocol3Server` for handling tracking-related requests.

use std::sync::Arc;

use quazal::prudp::ClientRegistry;
use quazal::rmc::Error;
use quazal::rmc::Protocol;
use quazal::ClientInfo;
use quazal::Context;
use slog::Logger;

use crate::login_required;
use crate::protocols::tracking_service::tracking_protocol_3::GetConfigurationRequest;
use crate::protocols::tracking_service::tracking_protocol_3::GetConfigurationResponse;
use crate::protocols::tracking_service::tracking_protocol_3::SendTagsRequest;
use crate::protocols::tracking_service::tracking_protocol_3::SendTagsResponse;
use crate::protocols::tracking_service::tracking_protocol_3::TrackingProtocol3Server;
use crate::protocols::tracking_service::tracking_protocol_3::TrackingProtocol3ServerTrait;
use crate::storage::Storage;

/// Implementation of the `TrackingProtocol3ServerTrait` for handling tracking requests.
struct TrackingProtocol3ServerImpl {
    storage: Arc<Storage>,
}

impl<T> TrackingProtocol3ServerTrait<T> for TrackingProtocol3ServerImpl {
    /// Handles the `GetConfiguration` request, returning a list of tracking tags.
    ///
    /// This function requires the client to be logged in. The list of tags returned
    /// depends on whether the "tracking" feature is enabled during compilation.
    /// If the "tracking" feature is not enabled, an empty list of tags is returned.
    fn get_configuration(
        &self,
        _logger: &Logger,
        _ctx: &Context,
        ci: &mut ClientInfo<T>,
        _request: GetConfigurationRequest,
        _client_registry: &ClientRegistry<T>,
        _socket: &std::net::UdpSocket,
    ) -> Result<GetConfigurationResponse, Error> {
        // Ensure the client is logged in before proceeding.
        login_required(&*ci)?;
        Ok(GetConfigurationResponse {
            // If the "tracking" feature is disabled, return an empty list of tags.
            #[cfg(not(feature = "tracking"))]
            tags: Vec::new(),
            // If the "tracking" feature is enabled, return a predefined list of tags.
            #[cfg(feature = "tracking")]
            tags: vec![
                "ADVCLIENT_STOP".to_string(),
                "ADVCTIOBJECTIVE_EVENT".to_string(),
                "ADVFRONTLINEOBJ_EVENT".to_string(),
                "ADVHACKING_EVENT".to_string(),
                "ADVRESPAWN_EVENT".to_string(),
                "ADVROUND_FINISH".to_string(),
                "ADVROUND_START".to_string(),
                "ADVSPAWNLOCATION_EVENT".to_string(),
                "ADVSPAWNVIS".to_string(),
                "ADVXP_GAINED".to_string(),
                "BLACKBOX_STOP".to_string(),
                "CINEMATIC_STOP".to_string(),
                "GADGET_EXPLOSION".to_string(),
                "GADGED_USED".to_string(),
                "GAME_START".to_string(),
                "GAME_STOP".to_string(),
                "LEVEL_END".to_string(),
                "LEVEL_START".to_string(),
                "LINKAPP_VIEW".to_string(),
                "LOBBY_ENTER".to_string(),
                "LOBBY_EXITHOST".to_string(),
                "LOBBY_EXITCLIENT".to_string(),
                "PLAYERBULLET_EVENT".to_string(),
                "PLAYER_DEATH".to_string(),
                "PLAYER_DETECT".to_string(),
                "PLAYER_HOSTAGE".to_string(),
                "PLAYER_KILL".to_string(),
                "PLAYER_LOADOUT".to_string(),
                "PLAYER_MARK".to_string(),
                "PLAYER_POS".to_string(),
                "PLAYER_REVIVE".to_string(),
                "TX_SPEND".to_string(),
                "UPLAY_START".to_string(),
                "UPLAY_STOP".to_string(),
                "WAVE_STOP".to_string(),
                "ADV_BUGREPORT".to_string(),
                "ADVCTIFLAG_POS".to_string(),
                "UPLAY_PASS".to_string(),
                "MENU_PASS".to_string(),
                "UPLAY_ACCOUNT".to_string(),
                "UPLAY_ACCOUNT_MENU".to_string(),
                "STOREACTION".to_string(),
                "SHADOWNET".to_string(),
                "GAME_LOC".to_string(),
                "PC_SPECS".to_string(),
                "LOBBY_COMPLETE".to_string(),
                "FPSCLIENT_START".to_string(),
                "FPSCLIENT_STOP".to_string(),
                "LEVEL_STOP".to_string(),
                "OBJECTIVE_START".to_string(),
                "OBJECTIVE_STOP".to_string(),
                "UPLAY_BROWSE".to_string(),
                "AWARD_UNLOCK".to_string(),
                "GAME_SAVE".to_string(),
                "INSTALL_START".to_string(),
                "INSTALL_STOP".to_string(),
                "MENU_ENTER".to_string(),
                "MENU_EXIT".to_string(),
                "MENU_OPTIONCHANGE".to_string(),
                "MM_RES".to_string(),
                "PLAYER_SAVED".to_string(),
                "UNINSTALL_START".to_string(),
                "UNINSTALL_STOP".to_string(),
                "VIDEO_START".to_string(),
                "VIDEO_STOP".to_string(),
                "BLACKBOX_END".to_string(),
                "PLAYER_DOWN".to_string(),
                "COMBO_END".to_string(),
            ],
        })
    }

    /// Handles the `SendTags` request, processing incoming tracking tags.
    ///
    /// This function requires the client to be logged in.
    fn send_tags(
        &self,
        logger: &Logger,
        _ctx: &Context,
        ci: &mut ClientInfo<T>,
        request: SendTagsRequest,
        _client_registry: &ClientRegistry<T>,
        _socket: &std::net::UdpSocket,
    ) -> Result<SendTagsResponse, Error> {
        let user_id = login_required(&*ci)?;
        
        // Try to get active session for the user
        let Some(game_session_id) = self.storage.get_active_session_for_user(user_id)
            .map_err(|e| {
                error!(logger, "Error getting active session for user {}: {e}", user_id);
                Error::InternalError
            })? else {
            // User is not in an active session, just log and continue
            debug!(logger, "User {} not in active session, skipping stat updates", user_id);
            return Ok(SendTagsResponse);
        };
        
        // Process each tag received
        for tag in &request.tag_data {
            let event_type = &tag.tag;
            
            // Save event to game_events table
            if let Err(e) = self.storage.save_game_event(
                game_session_id,
                user_id,
                event_type,
                Some(&tag.attributes),
            ) {
                warn!(logger, "Error saving game event: {e}");
            }
            
            // Update statistics based on event type
            let stat_type = match event_type.as_str() {
                "PLAYER_KILL" => {
                    info!(logger, "Player {} got a kill in session {}", user_id, game_session_id);
                    Some("kills")
                }
                "PLAYER_DEATH" => {
                    info!(logger, "Player {} died in session {}", user_id, game_session_id);
                    Some("deaths")
                }
                "PLAYER_DETECT" => {
                    debug!(logger, "Player {} detected in session {}", user_id, game_session_id);
                    Some("detects")
                }
                "PLAYER_REVIVE" => {
                    info!(logger, "Player {} revived someone in session {}", user_id, game_session_id);
                    Some("revives")
                }
                _ => None,
            };
            
            if let Some(stat) = stat_type {
                if let Err(e) = self.storage.increment_coop_stat(game_session_id, user_id, stat) {
                    warn!(logger, "Error incrementing stat {} for user {} in session {}: {e}", stat, user_id, game_session_id);
                }
            }
        }
        
        Ok(SendTagsResponse)
    }
}

/// Creates a new boxed `TrackingProtocol3Server` instance.
///
/// This function is typically used to register the tracking protocol
/// with the server's protocol dispatcher.
pub fn new_protocol<T: 'static>(storage: Arc<Storage>) -> Box<dyn Protocol<T>> {
    Box::new(TrackingProtocol3Server::new(TrackingProtocol3ServerImpl {
        storage,
    }))
}

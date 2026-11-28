# Observation data model (initial)

## Participant
- `participant_id` — pseudonymous identifier
- `study_id` — study or research project
- `participant_context` — optional self-described occupation/lifestyle context
- `consent_status` — consent and withdrawal tracking (implementation required before real collection)

## ObservationDay
- `day_id`
- `participant_id`
- `date`
- `day_type`
- `context_notes`
- `status`

## Activity
- `activity_id`
- `day_id`
- `activity_type`
- `place_label`
- `arrival_time`
- `departure_time`
- `latitude`, `longitude`
- `city_id` (nullable until resolved)
- `location_precision`
- `notes`

## Journey
- `journey_id`
- `day_id`
- `origin_activity_id` (optional)
- `destination_activity_id` (optional)
- `origin_label`, `destination_label`
- origin and destination coordinates
- `travel_mode`
- `departure_time`
- `reported_duration_minutes`
- `network_distance_meters`
- `routing_profile`
- `route_geometry`
- `routing_status`

## JourneyExperience
- `journey_id`
- `comfort_rating`
- `heat_exposure_rating`
- `shade_rating`
- `traffic_stress_rating`
- `reported_at`
- `notes`

## CityContext
- `city_id`
- `city_name`
- `country`
- `boundary_geometry`
- `analysis_crs`
- available data layers and source metadata

This is a conceptual model, not a final database schema. Validate field definitions, privacy requirements and collection burden through the pilot.

export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "17.2"
  }
  public: {
    Tables: {
      club_admin_audit_log: {
        Row: {
          actor_user_id: string | null
          club_id: string
          created_at: string
          details: NonNullable<Json>
          event_type: string
          id: string
          subject_user_id: string | null
        }
        ComputedFields: never
        Insert: {
          actor_user_id?: string | null
          club_id: string
          created_at?: string
          details?: NonNullable<Json>
          event_type: string
          id?: string
          subject_user_id?: string | null
        }
        Update: {
          actor_user_id?: string | null
          club_id?: string
          created_at?: string
          details?: NonNullable<Json>
          event_type?: string
          id?: string
          subject_user_id?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "club_admin_audit_log_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
        ]
      }
      club_matches: {
        Row: {
          club_id: string
          competition: string | null
          created_at: string
          goals_against: number | null
          goals_for: number | null
          home_away: string | null
          id: string
          kickoff_at: string | null
          match_status: string
          match_type: string | null
          notes: string | null
          opponent_name: string
          squad_id: string | null
          updated_at: string
          venue: string | null
        }
        ComputedFields: never
        Insert: {
          club_id: string
          competition?: string | null
          created_at?: string
          goals_against?: number | null
          goals_for?: number | null
          home_away?: string | null
          id?: string
          kickoff_at?: string | null
          match_status?: string
          match_type?: string | null
          notes?: string | null
          opponent_name: string
          squad_id?: string | null
          updated_at?: string
          venue?: string | null
        }
        Update: {
          club_id?: string
          competition?: string | null
          created_at?: string
          goals_against?: number | null
          goals_for?: number | null
          home_away?: string | null
          id?: string
          kickoff_at?: string | null
          match_status?: string
          match_type?: string | null
          notes?: string | null
          opponent_name?: string
          squad_id?: string | null
          updated_at?: string
          venue?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "club_matches_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "club_matches_club_id_squad_id_fkey"
            columns: ["club_id", "squad_id"]
            isOneToOne: false
            referencedRelation: "club_squads"
            referencedColumns: ["club_id", "id"]
          },
        ]
      }
      club_media_metadata: {
        Row: {
          byte_size: number | null
          club_id: string
          content_type: string | null
          created_at: string
          id: string
          media_kind: string
          object_path: string
          player_id: string | null
          uploaded_by: string | null
        }
        ComputedFields: never
        Insert: {
          byte_size?: number | null
          club_id: string
          content_type?: string | null
          created_at?: string
          id?: string
          media_kind: string
          object_path: string
          player_id?: string | null
          uploaded_by?: string | null
        }
        Update: {
          byte_size?: number | null
          club_id?: string
          content_type?: string | null
          created_at?: string
          id?: string
          media_kind?: string
          object_path?: string
          player_id?: string | null
          uploaded_by?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "club_media_metadata_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "club_media_metadata_club_id_player_id_fkey"
            columns: ["club_id", "player_id"]
            isOneToOne: false
            referencedRelation: "club_players"
            referencedColumns: ["club_id", "id"]
          },
        ]
      }
      club_memberships: {
        Row: {
          club_id: string
          created_at: string
          id: string
          membership_status: string
          role: string
          updated_at: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          club_id: string
          created_at?: string
          id?: string
          membership_status?: string
          role: string
          updated_at?: string
          user_id: string
        }
        Update: {
          club_id?: string
          created_at?: string
          id?: string
          membership_status?: string
          role?: string
          updated_at?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "club_memberships_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
        ]
      }
      club_players: {
        Row: {
          club_id: string
          created_at: string
          date_of_birth: string | null
          dominant_foot: string | null
          full_name: string
          id: string
          local_record_id: string | null
          nationality: string | null
          player_status: string
          preferred_name: string | null
          primary_position: string | null
          secondary_positions: string[]
          shirt_number: number | null
          squad_id: string | null
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          club_id: string
          created_at?: string
          date_of_birth?: string | null
          dominant_foot?: string | null
          full_name: string
          id?: string
          local_record_id?: string | null
          nationality?: string | null
          player_status?: string
          preferred_name?: string | null
          primary_position?: string | null
          secondary_positions?: string[]
          shirt_number?: number | null
          squad_id?: string | null
          updated_at?: string
        }
        Update: {
          club_id?: string
          created_at?: string
          date_of_birth?: string | null
          dominant_foot?: string | null
          full_name?: string
          id?: string
          local_record_id?: string | null
          nationality?: string | null
          player_status?: string
          preferred_name?: string | null
          primary_position?: string | null
          secondary_positions?: string[]
          shirt_number?: number | null
          squad_id?: string | null
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "club_players_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "club_players_club_id_squad_id_fkey"
            columns: ["club_id", "squad_id"]
            isOneToOne: false
            referencedRelation: "club_squads"
            referencedColumns: ["club_id", "id"]
          },
        ]
      }
      club_squads: {
        Row: {
          age_group: string | null
          club_id: string
          created_at: string
          gender_category: string | null
          id: string
          is_active: boolean
          season_label: string | null
          squad_name: string
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          age_group?: string | null
          club_id: string
          created_at?: string
          gender_category?: string | null
          id?: string
          is_active?: boolean
          season_label?: string | null
          squad_name: string
          updated_at?: string
        }
        Update: {
          age_group?: string | null
          club_id?: string
          created_at?: string
          gender_category?: string | null
          id?: string
          is_active?: boolean
          season_label?: string | null
          squad_name?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "club_squads_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
        ]
      }
      club_staff: {
        Row: {
          club_id: string
          created_at: string
          email: string | null
          full_name: string
          id: string
          phone: string | null
          role_title: string
          staff_status: string
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          club_id: string
          created_at?: string
          email?: string | null
          full_name: string
          id?: string
          phone?: string | null
          role_title: string
          staff_status?: string
          updated_at?: string
        }
        Update: {
          club_id?: string
          created_at?: string
          email?: string | null
          full_name?: string
          id?: string
          phone?: string | null
          role_title?: string
          staff_status?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "club_staff_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
        ]
      }
      club_sync_devices: {
        Row: {
          club_id: string
          created_at: string
          device_fingerprint_hash: string | null
          device_label: string | null
          device_status: string
          id: string
          last_seen_at: string | null
          user_id: string
        }
        ComputedFields: never
        Insert: {
          club_id: string
          created_at?: string
          device_fingerprint_hash?: string | null
          device_label?: string | null
          device_status?: string
          id?: string
          last_seen_at?: string | null
          user_id: string
        }
        Update: {
          club_id?: string
          created_at?: string
          device_fingerprint_hash?: string | null
          device_label?: string | null
          device_status?: string
          id?: string
          last_seen_at?: string | null
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "club_sync_devices_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
        ]
      }
      club_sync_events: {
        Row: {
          actor_user_id: string | null
          base_version: number | null
          club_id: string
          created_at: string
          device_id: string | null
          entity_id: string
          entity_table: string
          event_payload: NonNullable<Json>
          id: string
          operation: string
          resulting_version: number | null
        }
        ComputedFields: never
        Insert: {
          actor_user_id?: string | null
          base_version?: number | null
          club_id: string
          created_at?: string
          device_id?: string | null
          entity_id: string
          entity_table: string
          event_payload?: NonNullable<Json>
          id?: string
          operation: string
          resulting_version?: number | null
        }
        Update: {
          actor_user_id?: string | null
          base_version?: number | null
          club_id?: string
          created_at?: string
          device_id?: string | null
          entity_id?: string
          entity_table?: string
          event_payload?: NonNullable<Json>
          id?: string
          operation?: string
          resulting_version?: number | null
        }
        Relationships: [
          {
            foreignKeyName: "club_sync_events_club_id_device_id_fkey"
            columns: ["club_id", "device_id"]
            isOneToOne: false
            referencedRelation: "club_sync_devices"
            referencedColumns: ["club_id", "id"]
          },
          {
            foreignKeyName: "club_sync_events_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
        ]
      }
      club_workspaces: {
        Row: {
          club_name: string
          club_slug: string | null
          country_code: string
          created_at: string
          created_by: string | null
          id: string
          status: string
          timezone: string
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          club_name: string
          club_slug?: string | null
          country_code?: string
          created_at?: string
          created_by?: string | null
          id?: string
          status?: string
          timezone?: string
          updated_at?: string
        }
        Update: {
          club_name?: string
          club_slug?: string | null
          country_code?: string
          created_at?: string
          created_by?: string | null
          id?: string
          status?: string
          timezone?: string
          updated_at?: string
        }
        Relationships: []
      }
      tactical_boards: {
        Row: {
          board_name: string
          board_payload: NonNullable<Json>
          club_id: string
          created_at: string
          created_by: string | null
          formation: string | null
          id: string
          match_id: string | null
          squad_id: string | null
          updated_at: string
          version: number
        }
        ComputedFields: never
        Insert: {
          board_name: string
          board_payload?: NonNullable<Json>
          club_id: string
          created_at?: string
          created_by?: string | null
          formation?: string | null
          id?: string
          match_id?: string | null
          squad_id?: string | null
          updated_at?: string
          version?: number
        }
        Update: {
          board_name?: string
          board_payload?: NonNullable<Json>
          club_id?: string
          created_at?: string
          created_by?: string | null
          formation?: string | null
          id?: string
          match_id?: string | null
          squad_id?: string | null
          updated_at?: string
          version?: number
        }
        Relationships: [
          {
            foreignKeyName: "tactical_boards_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "tactical_boards_club_id_match_id_fkey"
            columns: ["club_id", "match_id"]
            isOneToOne: false
            referencedRelation: "club_matches"
            referencedColumns: ["club_id", "id"]
          },
          {
            foreignKeyName: "tactical_boards_club_id_squad_id_fkey"
            columns: ["club_id", "squad_id"]
            isOneToOne: false
            referencedRelation: "club_squads"
            referencedColumns: ["club_id", "id"]
          },
        ]
      }
      training_attendance: {
        Row: {
          attendance_status: string
          club_id: string
          id: string
          notes: string | null
          player_id: string
          recorded_at: string
          recorded_by: string | null
          session_id: string
        }
        ComputedFields: never
        Insert: {
          attendance_status: string
          club_id: string
          id?: string
          notes?: string | null
          player_id: string
          recorded_at?: string
          recorded_by?: string | null
          session_id: string
        }
        Update: {
          attendance_status?: string
          club_id?: string
          id?: string
          notes?: string | null
          player_id?: string
          recorded_at?: string
          recorded_by?: string | null
          session_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "training_attendance_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "training_attendance_club_id_player_id_fkey"
            columns: ["club_id", "player_id"]
            isOneToOne: false
            referencedRelation: "club_players"
            referencedColumns: ["club_id", "id"]
          },
          {
            foreignKeyName: "training_attendance_club_id_session_id_fkey"
            columns: ["club_id", "session_id"]
            isOneToOne: false
            referencedRelation: "training_sessions"
            referencedColumns: ["club_id", "id"]
          },
        ]
      }
      training_sessions: {
        Row: {
          club_id: string
          coach_user_id: string | null
          created_at: string
          ends_at: string | null
          id: string
          notes: string | null
          session_title: string
          session_type: string | null
          squad_id: string | null
          starts_at: string | null
          updated_at: string
          venue: string | null
        }
        ComputedFields: never
        Insert: {
          club_id: string
          coach_user_id?: string | null
          created_at?: string
          ends_at?: string | null
          id?: string
          notes?: string | null
          session_title: string
          session_type?: string | null
          squad_id?: string | null
          starts_at?: string | null
          updated_at?: string
          venue?: string | null
        }
        Update: {
          club_id?: string
          coach_user_id?: string | null
          created_at?: string
          ends_at?: string | null
          id?: string
          notes?: string | null
          session_title?: string
          session_type?: string | null
          squad_id?: string | null
          starts_at?: string | null
          updated_at?: string
          venue?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "training_sessions_club_id_fkey"
            columns: ["club_id"]
            isOneToOne: false
            referencedRelation: "club_workspaces"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "training_sessions_club_id_squad_id_fkey"
            columns: ["club_id", "squad_id"]
            isOneToOne: false
            referencedRelation: "club_squads"
            referencedColumns: ["club_id", "id"]
          },
        ]
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      pitchpilot_provision_club: {
        Args: { p_club_name: string; p_owner_id: string }
        Returns: {
          club_id: string
          membership_id: string
        }[]
      }
    }
    Enums: {
      [_ in never]: never
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {},
  },
} as const

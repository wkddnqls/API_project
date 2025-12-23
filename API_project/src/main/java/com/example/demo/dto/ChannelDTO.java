package com.example.demo.dto;


import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class ChannelDTO {

    private String channelName;        // CHANNEL_NAME
    private String channelId;          // CHANNEL_ID
    private long channelSubscribers;   // CHANNEL_SUBSCRIBERS
    private long totalViews;            // TOTAL_VIEWS
}

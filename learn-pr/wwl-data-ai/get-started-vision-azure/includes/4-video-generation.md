::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=cc0720e7-9912-4ee5-a577-eae2b0046a05]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

In addition to static images, we increasingly expect to consume visual content as video.

## Using video generation models from Foundry

Microsoft Foundry includes models for video generation, which you can use to create original video content.

![Screenshot of Foundry model catalog with video generation models displayed.](../media/video-generation-playground.png)

Video-generation models are available from multiple providers including a leading-edge family of models from **Fal** and the **Cosmos** range of omnimodal models from **Nvidia**.

Typical uses of video generation models include:

- Marketing and promotional videos
- Cinematic concept previews and trailers
- Educational and immersive media content

#### Video generation in the Foundry playground

Once you deploy an appropriate video generation model, you can test it in the Foundry portal playground. In the playground, you can also specify parameters like video dimensions and duration.

:::image type="content" source="../media/video-prompt-playground.png" alt-text="Screenshot of a video-generation model in the Foundry Playground with parameters and a prompt." lightbox="../media/video-prompt-playground.png":::

Your prompts to the video generation model should include a description of the content in the desired video. After a few minutes, the model produces a video.

## Using the REST Interface for video generation

You can use the **Foundry REST interface** to automate the video generation process.

>[!NOTE]
> A REST API (Representational State Transfer API) is a web interface that lets programs communicate using HTTP. An SDK as a developer-friendly toolkit built on top of that interface. You can always work with the underlying REST API, especially if an SDK in the programming language you are familiar with does not exist.
> You can use **curl** (short for Client URL) to call, or talk to, the REST API. Curl is a command line tool used to send and receive data over the internet. At its core, curl: makes HTTP requests (and other protocols), sends data to a server, and receives and prints the server’s response.

For example, the following code sample makes a REST call to a *Fal* model.

```bash
TOKEN=$(az account get-access-token \
  --scope https://cognitiveservices.azure.com/.default \
  --query accessToken --output tsv)

curl -X POST "https://ai-project-res.services.ai.azure.com/providers/falai/v1/lightricks/ltx-2.5/text-to-video/fast" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "model": "Fal-LTX-2.5-Fast",
    "prompt": "Wooly mammoths slowly walking in the ice.",
    "duration": 6,
    "resolution": "1080p",
    "aspect_ratio": "16:9"
}'
```

Video models are improving all the time, and Microsoft Foundry makes it easy to integrate them into creative solutions. Next, try out vision-enabled models, image generation, and video generation in Foundry yourself.

::: zone-end

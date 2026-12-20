Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771560;
	b=0lwA8hONKmKgCBUTIsjN40Rllvwq68qwgOLAB583gVnP4UU+WbS9RbYgRLn6gxjDcqhE
	 mvEQ5vODKCyCapEtao5v9um1yrT03NLkhfkbe5k3eVpcFkMXkfl+pxdUOgYIEy3U+OKWk
	 tVtvyTEHzOfH5Yx4et0sS8stZd9ird6ZyvOBcxG1pGEs3yOL7exnQegIvYEUW/4OG0CND
	 G76oBfbSmzr2sHCFXLuTV6doN79rKjugJyWu5JwQkuqdMTVxWADRnFbSG75f9KY8cIfBm
	 zcLAwSVeFqOeIYgZNwJUzZ1MX8OiJD6uVBkyHe2Q2gSk6h8U1zBUGBbYRrV0xz/rBRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771560;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oypTiGgdrWteEq+Z2BedTDu7CKq7WBUtSpu1d0wjZ9c=;
	b=a0RsErHEFbOmRDfiA/LRtXMRMv0H71Gn6AscI4jSc0FYAuSV9Z7YtcRxVysiuy1C9E4e
	 WYmByUlitrn6TWAJbucqHR8UOsrwglGuMVt1dGoDI+2wdTkpkf0yq08MTJQ08YRCwp/Da
	 dpfX9YNvkMVnf/v8vjxTkJFH8YhuFCzfYxFD6KDaHTxKEW3iuPS4feV/PO2I1+jSJjEPd
	 21pCbYiq3WrcOKZy0pt64p466+6gAU53UoZi1aPY4SUGaqggnK6dABNZnZkwKvgCifVlU
	 yHjnnWA9VXWFhJn8n1o6MEguwO7dYodyUHyWmq/dyy04NVq5p6LZSW++Fv9g2o0a2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gSWetif/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C87606A33C
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSWetif/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768D71F000DA;
	Sun, 20 Dec 2026 12:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797771560;
	bh=oypTiGgdrWteEq+Z2BedTDu7CKq7WBUtSpu1d0wjZ9c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gSWetif/QDxkNnQXqj+pENOE0SmrJaYMhm5fVZj3szRn1OiUy3q7OVvcNrwXAsMrQ
	 T/tz5dhWEttKTcB02nLqI447Z2XbKdySBBasuINvyP4vsvfzblT1O6jGWVy8RUMiEn
	 daEruMTG5rmjZPc3BIADY8utJdeQeGxA9iwmEvzXol/VXV9Caj2ZSAXj9/rv7udtRk
	 CtN7hoq9SRKNcpJ2lMBefg3wCN7PUecteRdvzA2EqBnz/D6evvVTyeemt6cDNbNqag
	 DwgylV0L4byG9Yy2iWDeNjmnxqnCUUqSo5q7/1BQgBggmTBlTopy1BSKpzICxbg+rA
	 ibNE1+B1V+Dcw==
Date: Sun, 20 Dec 2026 12:59:13 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Nicolas Ferre
 <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Maxime Ripard
 <mripard@kernel.org>, linux-iio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v7 05/10] iio: adc: at91_adc: convert to
 device_property_*() APIs
Message-ID: <20261220125913.786e1369@jic23-hlaptop>
In-Reply-To: <20261220-at91-adc-v7-v7-5-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
	<20261220-at91-adc-v7-v7-5-9ef936d4e3d9@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 14:21:19 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> Replace the OF-specific of_property_read_bool() and of_property_read_u32()
> calls in at91_adc_probe() and at91_adc_probe_dt_ts() with the
> firmware-agnostic device_property_read_bool() and
> device_property_read_u32() equivalents, so that the driver does not
> depend on device_node based property accessors.

Is this just modernisation or is there an expectation that the driver will
be used on platforms with different firmware types?

One trivial thing inline.

> 
> Rename at91_adc_probe_dt_ts() to at91_adc_probe_ts() since it no longer
> takes a device_node, report the actual property-read error along with
> the property name instead of a hard-coded -EINVAL, and use the local
> struct device pointer for the property accessors.
> 
> The atmel,adc-use-res string property is converted separately.
> 
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---
>  drivers/iio/adc/at91_adc.c | 58 ++++++++++++++++++++++++++++++----------------
>  1 file changed, 38 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
> index b6a665a1a29d..f69ec5653546 100644
> --- a/drivers/iio/adc/at91_adc.c
> +++ b/drivers/iio/adc/at91_adc.c
> @@ -791,13 +791,14 @@ static u32 calc_startup_ticks_9x5(u32 startup_time, u32 adc_clk_khz)
>  	return ticks;
>  }
>  
> -static int at91_adc_probe_dt_ts(struct device_node *node,
> -	struct at91_adc_state *st, struct device *dev)
> +static int at91_adc_probe_ts(struct device *dev, struct at91_adc_state *st)
>  {
> +	const char *propname;
>  	int ret;
>  	u32 prop;
>  
> -	ret = of_property_read_u32(node, "atmel,adc-ts-wires", &prop);
> +	propname = "atmel,adc-ts-wires";
> +	ret = device_property_read_u32(dev, propname, &prop);

Small thing that isn't worth a respin, but I'd not have bothered with
propname for the times where the value set it is used only once like here.
It neither saves on repetition nor makes the code more readable.

>  	if (ret) {
>  		dev_info(dev, "ADC Touch screen is disabled.\n");
>  		return 0;
> @@ -815,15 +816,21 @@ static int at91_adc_probe_dt_ts(struct device_node *node,
>  
>  	if (!st->caps->has_tsmr)
>  		return 0;


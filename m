Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550243;
	b=08L3nVja11zlkW+Dzen+XJGD4U3ZIFVZJjf3qkt+ZwtbnXPEYoGFlpGNbcf6XRCEAfOO
	 PDrNr656Xn9zXgkiQvjCYk/F4oB6D/rasF0JPMLQKO4m04wdrxJBldVpNUuVHlaeLoC7f
	 trhd26+F122pKhNByLngCafd1NB3+j0J6Zb11V6ZjAAaZ3GMFRqUSQWeZ+0LWeEDVAtVk
	 6G2t6+38w9QQ7FCVjkxjfj8bU0qzDHs1mOezjCbPrdQx6w9LA8V3EP74sJXVqIVEk1LVX
	 TAQhmeXEYlw/8pzub9rYTQmmF/6LTZL4Stw2tPZVuSYSGvGls6o4e+OI87wdgRnbu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550243;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J5XLIBhekg8ETsZWr0HsU5HaIdcVH0x104RAc6V2K7c=;
	b=XpL75JFfYjRVZDxO6JV08YT6eYOHY34fJIcScOihunp/VKWIaJog1vQrS3dPPL1i97pl
	 K6BeRK9EDQfPv5EK9k9TjcZwTe39Q5D4v++kDgGgxhMi17OqEfLrdxp38jOaDosnyzdp/
	 cDxG3NrHiBD6O0h+FQxktSlmOnyFeiJc7gaRmLrY2JJ1J5nmTCxeLWKrXunjYD8fnlWls
	 sixk6AQjh05b7as0jcFmEY1C9YOLWen9WIMwGJ+hRqUAPR9wnhiBwlLtjnQj8pQUb6u98
	 ZYfePzE9VdjK+6qyLSixmS5FIQ+njzy4mhwWynNJMZm3dOZO7XNWOF1ceJ02asq3+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Arcd8IvR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE835606A31F;
	Tue, 29 Dec 2026 13:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Arcd8IvR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0FE1F000D9;
	Tue, 29 Dec 2026 13:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798550243;
	bh=J5XLIBhekg8ETsZWr0HsU5HaIdcVH0x104RAc6V2K7c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Arcd8IvREBU3vILBQlFwIN+AYLZE/FJzxQb3yWdKkhWUqm5CkFkD9Muvs6EZnhJGl
	 6jyVCqi41m0pUu7ntnvQFJE6SGi7j3WuFPTz1PJhAXOLTROLACYGX/Fvu1xSbgSsPP
	 bJzTuDOcOXkr5xX+6eyO+899lwyz2EgUDH7xASTngI0KmzNxneCSvkLRViUyyGpwB5
	 WVWBBxtTJI3zUssaMWPEAxIkzfgCfZccI2CNTg2KMEAWNsvD2QMr1+FlDXUBgfKR1W
	 ofdcxDc8SV3b+7X8bjtrhwF3CDTWbtlPpeIb8GzgIUHDeAb8N5qL4s7i8q/QlGhWxl
	 vNkcdKIBXpVzw==
Date: Tue, 29 Dec 2026 13:17:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: ariana.lazar@microchip.com, vidhu.linux@gmail.com,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: dac: mcp47feb02: fix powerdown state read back
 at probe
Message-ID: <20261229131714.5bf910e9@jic23-hlaptop>
In-Reply-To: <20261228182640.2942317-1-luciano@lucianonery.dev>
References: <20261228182640.2942317-1-luciano@lucianonery.dev>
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

On Mon, 28 Dec 2026 18:26:40 +0000
Luciano Nery <luciano@lucianonery.dev> wrote:

> At probe the driver reads the power-down bits of each channel, but it
> derives the powerdown flag from the mode index, which is the register
> value minus one. For a channel that is powered down with 1 kOhm to
> ground, the default mode, the index is 0, so out_voltageY_powerdown reads
> 0 although the output is off. This happens when the driver is bound again
> while the chip keeps its state.
> 
> It can also happen on the first probe after power-on. store_eeprom saves
> the power-down register too, and the datasheet (DS20005375A, section
> 4.1.1) says that the nonvolatile configuration bits are latched into the
> volatile ones at power-on. Probe then reads 1 for a channel that was
> stored while powered down with 1 kOhm to ground.
> 
> Use the register value instead.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Opus 5.6 subagents.

This stuff belongs below the ---  It isn't considered useful to have
it in the git tree log.

> 
> Tested in QEMU with i2c-stub by powering the channel down in each mode
> and binding the driver again, not on real hardware. The EEPROM case was
> not tested, it comes from reading the code and the datasheet.

Probably also below the ---


> 
> Fixes: bf394cc80369 ("iio: dac: adding support for Microchip MCP47FEB02")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> ---
> Changes in v2:
> - Say in the commit message that this can also happen on the first probe,
>   when a power-down state was stored to the EEPROM (asked by Vidhu Sarwal
>   and Jonathan Cameron)
> - No code changes
> 
> v1: https://lore.kernel.org/all/20261224102630.1988169-1-luciano@lucianonery.dev/
> 
>  drivers/iio/dac/mcp47feb02-core.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/dac/mcp47feb02-core.c b/drivers/iio/dac/mcp47feb02-core.c
> index 30c23df6294e..a395e97a9cac 100644
> --- a/drivers/iio/dac/mcp47feb02-core.c
> +++ b/drivers/iio/dac/mcp47feb02-core.c
> @@ -879,7 +879,7 @@ static int mcp47feb02_init_ctrl_regs(struct mcp47feb02_data *data)
>  
>  		pd_tmp = field_get(MCP47FEB02_VREF_PD_MASK(i), pd_ch);
>  		data->chdata[i].powerdown_mode = pd_tmp ? (pd_tmp - 1) : pd_tmp;
> -		data->chdata[i].powerdown = !!(data->chdata[i].powerdown_mode);
> +		data->chdata[i].powerdown = !!pd_tmp;
>  	}
>  
>  	return 0;
> 
> base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c


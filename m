Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928058;
	b=pvCsU55WeEewWYqxYnTKZVl9hIRvMGMzS7o1oBxxUuu0PFHuGM0B49hLDs+BWkBqIRTS
	 8EsHEX3J+8PR9TH/V57cnNHT2YboAocs5F7/TzjhXKFFndDUIToyk+dV4mSpE2yBbCcBR
	 Z9bqin7G5KwgHAMqCYtRJykDF6Xe0t7DvqysuYgMhprOiqPFZ3NxXCf9FhdiT5WWX2xCG
	 wEZUALPox3swW4aMoYHELxAMpqFG3IE+tTzGr0olx+dbRijr6N92hL0amI0WRYHqJvTXK
	 SdA013rShWJnAVMsMOwrcbqcdLSMOeBrl/2vdqQqrtOEXuz7YR8K6QO41Sw3p/BDBEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928058;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LyuDW2l6ivAnRDQChvdvTUWtrNxbdHvhJ7RSUdACN/w=;
	b=Zlpe74EmQYb6pBEFz/cnDtpDvuUFzLnDUhptckA1UDvhCP0mtZC8un5yItOhcAkOz4SJ
	 nvVsHIBloH+AiRwM1ft6MPoBh/GQDfkGVFIXsSG+CSwJ2UzEy/77DM6m8Yvl78JioFwk3
	 iAVt/yEHs1nvhLn9/iLr35Hcy2q2HgVa1HOE/IoaIVey4UQFmdLksoeNF7IIBtSG0OqZO
	 Rfa4v6X3ZV2xqbEmYMowP1BaxKuCZmbf4FGpqyT9cwff6qUjK/jdhbFB/fvUhnO2IrVpA
	 cO3RuQVcn+Mp+/cEvyu9ooEu8zjLZoXXHhUHPm4Rz85Irit7DC4UPUMGzEdxWtzI+lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fq2Ypcns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47CE606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 08:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fq2Ypcns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FD8E1F000D9;
	Tue, 22 Dec 2026 08:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928058;
	bh=LyuDW2l6ivAnRDQChvdvTUWtrNxbdHvhJ7RSUdACN/w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fq2YpcnsHp8wuGI2dQsqfr1UN3IQhOnX0UME4f8rWy/BXIPZA5TesnOE1Xm8Mflkg
	 r8RmMxTQwT6deAwcEv21XGo5eAahJwRFS7TxPOGs/na1oqz4Le6b/z0ipSj+isFhY+
	 vBH8J/DcKmLB6/rYpGfaxIHS0kRQY5v/9nb/YhdBNc345wCyDZM8MICdq27UnC0DN6
	 M070WlE95seuKuH9N0jvoJgiZR5d042AxeY9SPquSqqkbRGltEAwtoKF33QgdumNIm
	 EipHauEhEZqANp3X4rmVKPDISHGBEyy3UiDpe9Wlc0C1oJ4JbYz+suR5HbiZYo7VxX
	 l38wcXM0E2xGg==
Message-ID: <92de00b5-b6b5-4377-9a80-c13141089993@kernel.org>
Date: Tue, 22 Dec 2026 09:27:34 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: chemical: scd4x: cache measurements to improve
 performance
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 Roan van Dijk <roan@protonic.nl>, Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
References: <20261221203137.5924-1-vadim.fedorenko@linux.dev>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261221203137.5924-1-vadim.fedorenko@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 21-Dec-26 21:31, Vadim Fedorenko wrote:
> SCD4x sensors cannot update measurement values immediately, and it takes
> up to 15 seconds to sequentially read all 3 values. Actually, the sensor
> returns all values in one command, but only 1 value is consumed at once.
> 
> Cache all values for 15 seconds to avoid extensive readings. The basic
> usecase is to report last measurements to sequential reads of channels.
> 
> Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
> ---
>  drivers/iio/chemical/scd4x.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/chemical/scd4x.c b/drivers/iio/chemical/scd4x.c
> index 23a326fb62a7..63f5e851017f 100644
> --- a/drivers/iio/chemical/scd4x.c
> +++ b/drivers/iio/chemical/scd4x.c
> @@ -68,6 +68,9 @@ struct scd4x_state {
>  	/* maintain access to device, to prevent concurrent reads/writes */
>  	struct mutex lock;
>  	struct regulator *vdd;
> +	/* time of last readings in jiffies */
> +	unsigned long readings_jfs;
> +	u16 buf[3];
>  };
>  
>  DECLARE_CRC8_TABLE(scd4x_crc8_table);
> @@ -317,13 +320,29 @@ static int scd4x_wait_meas_poll(struct scd4x_state *state)
>  
>  static int scd4x_read_poll(struct scd4x_state *state, uint16_t *buf)
>  {
> +	unsigned long readings_jfs;
>  	int ret;
>  
> +	readings_jfs = state->readings_jfs;

Please add jiffies.h to the include list.

> +	if (time_before(readings_jfs + secs_to_jiffies(15))) {

And this fails to build. time_before() takes two arguments.

drivers/iio/chemical/scd4x.c: In function ‘scd4x_read_poll’:
drivers/iio/chemical/scd4x.c:328:59: error: macro "time_before" requires 2 arguments, but only 1 given
  328 |         if (time_before(readings_jfs + secs_to_jiffies(15))) {
      |                                                           ^
In file included from ./include/linux/delay.h:14,
                 from drivers/iio/chemical/scd4x.c:16:
./include/linux/jiffies.h:134:9: note: macro "time_before" defined here
  134 | #define time_before(a,b)        time_after(b,a)
      |         ^~~~~~~~~~~

Also, please check Sashiko's reviews for some more subtle issues.
https://sashiko.dev/#/patchset/20261221203137.5924-1-vadim.fedorenko%40linux.dev

-- 
Kind regards,
Joshua Crofts


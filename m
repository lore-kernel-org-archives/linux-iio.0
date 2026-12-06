Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532288;
	b=QsIcsuUTExyNezYdBdmUeiD0wVdRl4RDioH5gUIP/xuMiIOAmkdX8cz/nZkdKJYwX5li
	 JTDy8IvJ8nRIwF410s1lyy3BY4Hf+2Ls+RxoqgBoTdnNziNMp+e2rO/kX0FSX7eLFpO1L
	 UqvunejbuRYmVisTZa1nCHxK6IwGGIn7MK9JJB2b+tIe2Oh6OS6wrWmlvZtZy3jgtPTiz
	 iwrYbUd8fyLUzbzWTIhsjzkLY/SAEA+lSB2I8GkXX9EmH4qIVVMJElQZVE0IQt4gBO/Lr
	 nvDU2OuoKoCyXX8RJ7z9RC/IJBquLSbiiWAXzeGZPPyQbiWboalHEeWauUOrbx1Aj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
	b=dwMemf8YkRU4nnTzKbLq4Kd3H2nq3kWwSOhUDHqIKcE4SdkZaDLljci7WxxVYMq8FF2+
	 B3cFLOonn5Tp4elV9X6Gs6Dl3b0N0i/BlspSrWDY6AQqlJUfb5dwnRTuGWSKWuFFPmPBJ
	 6rs5FjRa6sdT5yV01Ys/gPpYzxOsKJ/yywMW2eatD1wlZ8VlZ7h8RKTxsa61jmWItdaNC
	 yDvajUOvvhvjV1QfXWwmVJOV+liCNRJsF7F5rtPEuHvIbAwKx0XR2X1ALc1V5Q525yzOV
	 v/7p5PsT2TyyUmkUkYzpGQMGxq9hEigh19l5l/Usl6CSK5mQAgv67ByKa29J/MzLXMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DFB606A32F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 04:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2DFB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso3291215eec.1
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 20:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532287; x=1797137087; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=GzDavPbaXPZ+iBsSma0C5l/r/CBm7TQ/fF9VgUUSuNguBy5AB4k6WluweGarrhGZzk
         IbUAvTYJ+CEoayUyH3WB1ijvw9xdXTSQn6npKJKpy9bTnSWv5foktXfARFBpEWEAUq3X
         jznOWRtXNxwBjjWxnXgekKLH7+53W1618WhYD62WLTySUxStG9gibjRClB2cPez4mcTY
         J/k1mahtgNIg5zX6VAikaO3YQUqlcow2OVdJhYKhYSrKvgB/CE4YIu2VkV1x00EkRfGq
         3qHEZw3b3pJziPnRoGqZ03zejONwHZgQFd5BhxTsOGuH62p1yilzhIiUgZgH84CM4ahk
         PqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532287; x=1797137087;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=k3h2DgYUJNaHLwTqFp8YbCauidhIxekE8ORQ9LD7aat3ZJuNLRr6ZUvFEnmjSFB8Pe
         NBkFIyT35bnpsvUIznL6/Riix5GZmHmecUmiDcTtRqhqXqgDd0PWmRe+Liv1UmCcaTL+
         rGUApibk7EWnrRcEIv2VvwxQtKsRJP4HC+otLuCZAR26IqSfV66uNhNbgP7V0O/A9/JW
         06X/qGCo9jyLtrZwYKHiY+NzImvof4d0gxIqVChCgsOw01Qb+S/ILobyN0DqcQpZjiaW
         AEEbqD3mzhNi62EtL26pBzoo6Ons9/GySbKz2dEBvBiMO+rfRdukR1mm4bfvjTo9e6sk
         mgfA==
X-Forwarded-Encrypted: i=1; AL+hErG+2mVyP3DAuY/Rqv24UuNwM7qaJo8ELAuxwJJqUGaHKu+yxnDYyyWCOhkmgmp5vPPC4sII+2Tr5fQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7C2U6qpqNDg4INByv5AuHV/xbuUUkld3UByYfh3X1kYZqp9i2
	75szSoi9iYybWFtmqLjoZBaegLAiUgDuJlY2d5bi92JgDR9l2UvlVb6v
X-Gm-Gg: AZFdTZedHqixaOv+q3prt1kdEWasCfTkx9SLwdYPN4wae6jPGy5bKEu9ipjmsV6gJAm
	F1OJPu++6nSlU/q3Hxl4U0iFA7zK8hFcfDeORo9MWY5eOWynTbiozvbI4iyoNoTTJ57HHeLjmrW
	R70lcoWStipVMJXqtcVlVS1IHqcMJUYWWv2yEYKTYfRS8bBgfxe3z0uc8Xx7+R1g044WOrk+ti6
	1UMAGRGy9gzCa2nyLdET9zbUiiIESZm4Bvi74L41+8MOTfo9NCSqZxz8W4uyy2XGCITwjtrfBAx
	rz/giO01aKoRjo5cfYhc8y6ZrEMpBlXPmLof4pey9lS7PPb11eqiJ/U7N0IzXy+dqSVl7VmrSEl
	BeMOfAfv1+TjES5a12p3yqjf6JhztD6W7QIZ3z1Gc3QucRI6Ge+ioY6wUYeBTxakzCVLN/Wyy6Y
	u4KqHpqp5kF3zeGsdCsdsgbjxZbOvlB5np+S0AqYUG0i0bV4ptmoZcFxSpiO4EBr07HWWtC2YY1
	kOp0utuqU4EwsZSAc5d+BckkGqqr5+8vZ3u9ywepCncmOcJpy+5tp8MnBeLvOx2DD6ZIKMCcm6E
	zfYkvaqQvjsbePpH0uXwJ52vei2RACmbyQ/3csWlhQC2li0/dfhKqCoYv4E3v7XD1eqhPA==
X-Received: by 2002:a05:7301:db83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-38752199254mr7383193eec.33.1796532286835;
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm26493058eec.13.2026.12.05.20.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Date: Sat, 5 Dec 2026 20:44:42 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: matemolnar88@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
Message-ID: <axTnsH2GJSzR2I9C@google.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
 <20261206-axp192-v7-8-0200fc77da53@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-axp192-v7-8-0200fc77da53@gmail.com>

On Sun, Dec 06, 2026 at 04:09:00AM +0100, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> The AXP192 has no rising/falling edge interrupts for the power key.
> It only raises short-press and long-press events, after the key has
> been released. Add an axp192-pek variant that reports each of those as
> a complete press, so userspace sees a normal KEY_POWER press/release.
> 
> Set the variant info before the input device is registered, as the
> interrupt handler now uses it.
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
>  1 file changed, 27 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20x-pek.c
> index a02cdabcf..739da57ca 100644
> --- a/drivers/input/misc/axp20x-pek.c
> +++ b/drivers/input/misc/axp20x-pek.c
> @@ -35,6 +35,11 @@ struct axp20x_info {
>  	unsigned int startup_mask;
>  	const struct axp20x_time *shutdown_time;
>  	unsigned int shutdown_mask;
> +	/*
> +	 * The PMIC only reports short and long presses after the button is
> +	 * released, not the edges, so each event is a complete press.
> +	 */
> +	bool press_events_only;

Does it still register 2 interrupts?

Thanks.

-- 
Dmitry

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069647;
	b=Fo/T5HR3/i9tFGMofL75yUxFK667XQxDqR/p0Nq3xV4DeUXx0WFLo8UkdIWg9FtGRe/B
	 aTNTbQJ9wE6FeZPhw+PwSTPcPoxs3r9E27UlXNAKU4K+Lz691den4MOTeDJbGHvHuRypF
	 QxOLnYmYfQNvS25ha50c6F1v2iTtR59YTigafAPKyvL+0CPuwGzqPCPFC9hQ56dZgPA3Y
	 xYs5K1mQVBaxNibLprD6g7f/PgfMzI6OydbgeytJa2i1Nu3O/ZP1MG4HiG2BFrP/eekZh
	 ck9BA0g8MofUuMIWbVIXBOINZrAAZQJ0U2RkP5UoxRdFCeWnsrdY7egJr+OPnBQXK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4jS/qnc6wTJ0/lJUQHvVhJzY5Nd6rPqjwaVZVmvJq2g=;
	b=G5Qk6o/ET0D83LIqNq1QA1xbQc/lQGLW6e/udcGUX3D/zWxEdXoIgpUEQRjd/SUnfDcG
	 6qXo87TQ7d2yYtkyMaNm6oDKNztq+KpXAON9XRWzcf1NusQfx7clWl1JiQe/nahJGZkss
	 dvpk3XigLahpANheY4pZ80CHDp/osOq1z8wbr+Apk6FG1U8WSwds2p+ndBKHq2DdE1GUj
	 EqxSL/QzySd/z+HSHlTTPCzrry9HswlLyLiJ7S9zEWLhswCm7WT9pzQ5sQsc2bIf2iWYb
	 1Wf5s8gNnkaTTJ7tLPQoxFSlMKDap8zeYhhIfiSkK6Ukg0XBX5vUSn+37Y4F9lNHOkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTpS446a;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05976606A325
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 20:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05976606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTpS446a
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5efe82316d2so1411553e0c.0
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 12:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069646; x=1796674446; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4jS/qnc6wTJ0/lJUQHvVhJzY5Nd6rPqjwaVZVmvJq2g=;
        b=XTpS446a2xE+dnUAU9g9e7H6RG9NrjLYeamGe3PJeNALuJWaGtEQ1V6IBcQVfsPESZ
         XQM1mzySyHZ9/PL78opBwSnvgBJb8rdOCabhnMu1QkDUn3PHy19arD+uihhzQOHODsEF
         A97oIczJggJ0cCyQtElaqHYUU968jxb1C/B673wiSwGn+/6J4o3OTgjUJ/ksYx7knqVA
         QzcHS3xTXFzy6LoF+AdTG7gtnLWm2bRLrWsKmyxKe2HKJnMwS+Vsh8WIbyRI1rBCOW5S
         gBYLzOx6g9O4qq5C1KdxqjcZMlrYPWsDPlM4bG+pkJCTxassiU4I7HyCJo943Von4QxC
         ohcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069646; x=1796674446;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jS/qnc6wTJ0/lJUQHvVhJzY5Nd6rPqjwaVZVmvJq2g=;
        b=cOL388NWhfDiAxr7QlAvtKHDrG5m9c+1sZGlFRj561qWOm8z7fVX1ams9jqsDR9gaQ
         FymDThXva04LfaxnRs274WZ6otsh4jJc2xErWAI8XJF9goZF2JIqjs7rtdZ2xZ7OhXnZ
         ZwfWOmFV2NNCZ9UAoXjsYH53DVDxuJ/5+QjGL2Vzj3mdSzk+Ga3eeLhzoe2d6IllwX1h
         8JEsmhTu7q5b66EM2F0oXQhNOzC1ncQhGKgBBl09wlI6TjXZYEKGTSM/UaAwaJcpjVpj
         aCmrph4LxaQOYdKTHC2CC8sOMAnkmF0FHmHv+U4sixLb5Lfr7vIKpGlzNK54uk4U1VN/
         YPlQ==
X-Forwarded-Encrypted: i=1; AL+hErGKsdP2vOTBLu1gU447/HW6ldUyx78Q7HG5aE+80k1JpW7H0hjR2xdSd8pFrxeyUbGXe1mOUmsbzTI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gMaPWRMpiVqen4GjS9OU+YcJpYWmrVpYdodkPxo9Jg3I/jg7f
	dGcvNk2zS9DuyW/q3EbFlqoRlorApgT0oJ1vMCHSQDVJ///tCwLoREvI
X-Gm-Gg: AZFdTZfw+yXd/RGUD+WWLPon4K+98E8xQTx0fyMeCZz4agRvatOyW9i87sAWP6mBqLP
	MR8pcjXpCP2MPGQrxAcIabMU+oI+SaeJOXhwWRJ++ga58ns8zfk0Bp3UPSa9ff1WvRJrmXOXAyy
	Y3MD3QNq7qxvWzE+hh4lGfWlrX/mL58UOFfeJJuQOTUJ6SeEnbmWnqRBqCMFFPsZR/Iq3BoCDjm
	q3z2X47nT6tUfqwnz/+9z2zecMbmFEpwvH8+98JiimGkteC1oU2vaG+3yOawpu6Sw0IygQxiIs1
	59EyWM+utLUGwYu+7K1dQZlWS4C3247o+Ojm9lM63b5u5Hug7F2n4CspBE4HH3TConYMo3bvsH4
	FgCQhfat43tjTDT9x9ejm8u6Bu3qRPZeJ56RfoyYg42ENlL9cEeoHCjexwVN3af3CYfvoHLvFIK
	d62gEuWlxdKHYiarc0meD+LT0zLW09LWpntrsCAdPOYxIxXO7mQqv4qQuha2vUMUc70e4uDHDaz
	5otQJCxGVmIroPb0XJ2qWiEkjg2XzCiIY6b0C1x9EHtU4v/4622WwepH6EoZBuXsoP9HYyhyGcO
	sgmLwZJp40ioPLuCMNmSdrxdOhs8yNZUTZC/
X-Received: by 2002:a05:6122:180d:b0:5ee:5a50:be0d with SMTP id 71dfb90a1353d-5ee8adf698dmr15799926e0c.1.1796069645714;
        Mon, 30 Nov 2026 12:14:05 -0800 (PST)
Received: from localhost ([2804:30c:915:2300:82c4:399b:a3d4:4b54])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm2104948e0c.10.2026.11.30.12.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:05 -0800 (PST)
Date: Mon, 30 Nov 2026 17:15:36 -0300
From: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux@analog.com, Michael.Hennerich@analog.com, nuno.sa@analog.com,
	eblanc@baylibre.com, dlechner@baylibre.com, andy@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	olivier.moysan@foss.st.com
Subject: Re: [PATCH v2 0/5] Add support for ADA4355
Message-ID: <aw3ZaJTDA6Fl0BdO@debian-BULLSEYE-live-builder-AMD64>
References: <cover.1795816065.git.marcelo.schmitt@analog.com>
 <20261127233250.30bb880e@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127233250.30bb880e@jic23-hlaptop>

On 11/27, Jonathan Cameron wrote:
> On Fri, 27 Nov 2026 18:51:32 -0300
> Marcelo Schmitt <marcelo.schmitt@analog.com> wrote:
> 
> > ADA4355 (and ADA4356) are programmable transimpedance, current to bits receivers.
> > ADA4356 main difference from ADA4355 is the set of configurable transimpedance
> > (Tz) options which result in different scaling to miliampere units.
> > 
> > Change log v1 -> v2:
> > [device tree]
> > - Added explanation about why the parts can have a fallback compatible.
> > [IIO]
> > - Improved backend interface documentation.
> > - Fixed mistake on the scale to mA.
> > - Made reads to the mA scale also synch with scale write operations.
> > - Set buffer setup ops to enable backend channel.
> > - Enabled vcc supply.
> > - Stop calibration on lane calibration error.
> > - Removed unneeded includes
> > - Alternative in_range check.
> > - Declaring loop counters within loop declaration.
> > - Unknown chip ID message update.
> > - No longer keeping extra IIO channel pointer in state struct.
> > 
> > Previous submissions:
> >   v1: https://lore.kernel.org/linux-iio/cover.1795003864.git.marcelo.schmitt@analog.com/
> I'm sure you'd check anyway but for anyone else reading along, Sashiko
> is not at all happy with the binding.
> 
The suggestions seem valid so I'll probably apply them all.

> + some smaller bits in the driver parts.
> 
They make sense. Thanks for reviewing.

> As such I might take a somewhat more superficial look than otherwise at least
> partly due to my 483 unread IIO related emails.
> 
No rush. This would probably not make it into kernel 7.4 and I'll be taking some
weeks off. v3 migth only be ready in late december.

Thanks,
Marcelo

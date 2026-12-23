Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047320;
	b=X9W8xj//jSvjmXhF30L5FyiAW3cFlk5GskdJi/3l2G4/S9sbw3v0t9Q1bpf1QTUL6tqO
	 /nOePiYhMGzVxiQOSjT3u5IuI76QDPW6SYa29zqzb9k057/+UPGkNiwhqyEYJUzhCSDEs
	 0lFo4nffZ3UZ+iX6YpTG1JVVqHtydJnHub1M7MneJedq0iz+oazRns3tOybxyVs6UklnM
	 oieryyWOSGy9jMWwHWoi2pHKhP2fiI1G7sgU22tpKT8R1MMeXk3Ua8nDZzcHhevq2+voa
	 Kg+mE/WG36RLqHkQAe9MDswEEyIrM8PUrvA6HCeOHHGSC81DmUO5bGs/gx1js34qG0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047320;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c/gY2u97WrbafBICoGypkzpkuCiZT80onFfX670kjCI=;
	b=U9XaozEpHMYQFhlI92H503TVVfgKHMsamBCigmaz0vJWzh+vAG3g+tMU7H7VC2NroZ8+
	 s6sHEJ1+0qvJ/xcPlUGrsY6qbH/pVZj0B/Q4VP5pYNvq8kF9+xWvD9Dx5b8OIgr7/Qg9R
	 f+kp7BTlKiYS2nbSBTKR4LIeB9CfzB1XgosDopinkQih1QgvIL0cHixRLS/BlgdYctO+c
	 NaVhcrDvjzNvkiDay0PkCBsLc7LQlWOxoWIe2sQyDE4ULEXkMrvsrktuyFA7fZxxiJE6y
	 qwWHX7eqtOctiDGxdOGsJloMJYkdB+CKEmlkXhj+ygnY/c/WdSq2RuODTTPmdfQl4bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehT3Yjse;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DED606A31A;
	Wed, 23 Dec 2026 17:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehT3Yjse
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573F71F000DB;
	Wed, 23 Dec 2026 17:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047319;
	bh=c/gY2u97WrbafBICoGypkzpkuCiZT80onFfX670kjCI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ehT3Yjse1GxyJuQYZS4N/yltT6FLzJJRwkYtvGXlc33tsVaq6w0DMPtbbikxdVmmL
	 UwpKv/N+7MFEdZoVFep90fKuIJ+hjZolS+P8p9ySNXP8edt77hApvuFSRCja1H8Lfx
	 +ygYd+LfGYNc2BVRvTcRdU8bHLdpt9iIqgcwNdzOpIIe0kOPal6iRP+NYTeddOnRk2
	 9FwavVyIDrsF4BsJrYVckH92EtUPX2elY2YAk1JsgRrPy8Us9mMtRC7rgG2obkDJnz
	 5+HXfT9mhwTjMMVgWQazgisC2gJdRIb1r7H+Oo4p2eaA055WvzlcUk6OqaDWda73v3
	 umRGFicNg2zhg==
Date: Wed, 23 Dec 2026 17:35:08 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux@analog.com>,
 <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
 <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v3 4/5] dt-bindings: iio: adc: Add ADA4355
Message-ID: <20261223173508.1c46d648@jic23-hlaptop>
In-Reply-To: <9f9cb544d88da4826de9614aeebc2dd3606ba3ed.1797961545.git.marcelo.schmitt@analog.com>
References: <cover.1797961545.git.marcelo.schmitt@analog.com>
	<9f9cb544d88da4826de9614aeebc2dd3606ba3ed.1797961545.git.marcelo.schmitt@analog.com>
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

On Tue, 22 Dec 2026 15:00:51 -0300
Marcelo Schmitt <marcelo.schmitt@analog.com> wrote:

> The ADA4355 is an integrated analog front-end and 14-bit analog-to-digital
> converter with a serial LVDS data interface.
> 
> ADA4356 is similar to ADA4355 but has a different set of selectable input
> configurations that leads to a different scaling factor to get to
> milliampere units. A system with a ADA4356 device matching/fallingback to a
> device driver only supporting ADA4355 would get the wrong _scale from the
> IIO device driver, leaving users unable to accurately read data in
> milliampere units. ADA4355 cannot fallback to ADA4356 for the same reason.
> 
> Document how to describe ADA4355 and similar devices in device tree.
> 
> Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
> ---

> diff --git a/MAINTAINERS b/MAINTAINERS
> index db097828036f..4f52c2bdc90e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1783,6 +1783,13 @@ W:	https://ez.analog.com/linux-software-drivers
>  F:	Documentation/devicetree/bindings/iio/amplifiers/adi,ada4250.yaml
>  F:	drivers/iio/amplifiers/ada4250.c
>  
> +ANALOG DEVICES INC ADA4355 DRIVER
> +M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
> +L:	linux-iio@vger.kernel.org

If you end up doing a v4, drop the list. If not I'll do so whilst applying.
We are now relying on the main IIO entry to provide that rather than
having lots of copies of the same information.



> +S:	Supported
> +W:	https://ez.analog.com/linux-software-drivers
> +F:	Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
> +
>  ANALOG DEVICES INC ADE9000 DRIVER
>  M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
>  S:	Supported


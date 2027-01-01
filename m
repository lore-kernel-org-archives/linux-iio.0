Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817149;
	b=rGDxs4g12jknGp+Pcvrn7zpIDGu4R/TitRC6xqX3NG1l9N95U1CdwFyCmnvm3jf1cEbh
	 4vOW4NDiGNlvVs4eehvRRbW1hv2yFzC803RX/A4USG62jcvaUfcrT8vH9dJ0Vk9Y+Q0rw
	 5K9Tvt4U9BmTPSqQZBes8Q/K8ZzFmXWOHYs/j4texyrA+tqq/YKfGaGda/8VDMXtqveK5
	 3FKc75tS0XXOz5n1FS9IJoS2F3Calw/S0iX2mq48n5JSCP9M23PATp2mheXmsRQOVxQDS
	 mnareCy9BxV2jGypFrYwoMc6howTEtxB/qq6nInX+w5rAnkSWdLkPdhMuMja1aXDvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817149;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eoZkBFvf4W3uxJhXQ29fR+6ilo6cYy51Et8f9LSUTvk=;
	b=vLzg/2cpfIErVm0hOvriAmVYPETrNt8oWym9pyEqK9HX8yGjRp4e4NmsxOCxQ8IE1VFo
	 kuundWrMP3tMLfjkEmGbwiWPmMxBqSIz5mzPpSwQfo9ZxTHXypGhwGfpD8TDBdlJtBpZh
	 XiIDf+/aUBDwQqSpyjYb65Pri9ESZ8CtYvJ2FQ7yjVPXGgEhGfI0O86GwXEPJ3q07Kejq
	 CVbyCalC6nCkYQ0aSifvltl0siSHaDogjTc6zkXo9dvm33pstgMxaTc1hxAst7cTBCWIo
	 JBfHaEQahtMN0LuZQehAS4hsiGpAx1CcxcEs/RAh9IuHYji5QX1xa2xgi2pdPkJVPJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jctNrcM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309B1606A31F;
	Fri,  1 Jan 2027 15:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jctNrcM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503E11F000C4;
	Fri,  1 Jan 2027 15:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798817148;
	bh=eoZkBFvf4W3uxJhXQ29fR+6ilo6cYy51Et8f9LSUTvk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jctNrcM0GK7Q/1uay+L3Ou+cw9/S0k+8oGEK4Dmwai5ObLamwef6vWHv1NQcZcVtX
	 aby+xhtRiL5Dz6PKMigbBdOPXDTPC5DCTcjgNq7jI9K/RqUUPeM5FNfSDWaEfV7RYs
	 tcbElftUN0t5UsYoFANaAjiLlonEpvwIOqg0zQcxbUKT0WHFOclaq+/mL+2xsm+wns
	 Pea1Q0AymzlYjXiveJaLP7AdtKdp+sFdTG90iLNgKygH5bXY/EuXAE4EfWGUezCh99
	 v0vy6PiE1Sv8N2G2/h5uCczG7OrZahvZOyWjCNJiJJpgcEviEu9/+Lcsi4Zjdxjy8h
	 Bf8utdZv+fLGw==
Date: Fri, 1 Jan 2027 15:25:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Cc: bruce.tsao@analog.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/9] iio: dac: ad5758: add has_dcdc and has_crc to
 chip_info
Message-ID: <20270101152538.30c2656a@jic23-hlaptop>
In-Reply-To: <20261231-ad5413-upstream-v3-5-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
	<20261231-ad5413-upstream-v3-5-cdb880ce3280@analog.com>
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

On Thu, 31 Dec 2026 22:45:41 +0800
Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org> wrote:

> From: Bruce Tsao <bruce.tsao@analog.com>
> 
> Add two flags to the chip_info for features in which the devices of
> the family differ: whether the device has a dc-to-dc converter and
> whether the SPI frames carry a CRC. The AD5758 has the converter and
> does not use the CRC, so its behaviour does not change.

Given the code explicitly turns off crc, I'm kind of assuming it
is there on the ad5758. Why is it turned off?

It would be nice to capture a justification of that here.

> 
> This prepares for adding the AD5413, which has no dc-to-dc converter
> and keeps the CRC enabled.
> 
> No functional change intended.
> 
> Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
>


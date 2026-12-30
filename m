Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640937;
	b=sXv+7ibFAZtHdQTqRAf0NpK0fyeDTHMeq0Wi0RQsnSf7MRAlSr3f0QxgmtWSK7kFYfYl
	 AIkznpD6TZTxz8iCu9daWPsZfNq0ujXe9Og+QJLnLIPDyOwG4xAgU8QIUBT6WiOvYimrC
	 w1p8zJS3m50xgtDjz9rjbHHNaVeI2/P93RCNRwWWaw/k6JP/Fk3+Ya8dVQmCeKDlTgLla
	 SOMjhBfS+qfITnizz22r/bLrEqyWgMWm37hEOZn0bkqcNx1Y62mPlPzZRwSbOHVgXDt8u
	 doJz51488v1FZZoB56F8hgdWM5uHuPUD88oWMBXu34rcPZPZC/VnMlWXKDpLP/yOy5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640937;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9KIEvbTUuGNhDIj1ofU9b6uIvG2CCiQLdfTth/HuEgc=;
	b=fr0/HqtONKG06fkeQXKkt10bhDM+MS1P70IphA4EmB71naXrwv0EiJxInNA6ZVki89c6
	 KARZdNdYjfeQAVOgT4dMGrAO+UqRohMHWWhIscK45HKIQ3lJ1dTOa5PDUh6JFMkEUGC4G
	 iPZZj4Eh3CR2TQZ6bBFztOYQEbli/fg9ZnTg2CBlvr54a76FOQQ0slV/DAKwFJvqqU0Ch
	 +49DGFnfH5vl0Bc1sD55yyrjjpJwGExHUtFqBfy88cFUqh4LY2qA4jL05yx2rQ2Ve6pLg
	 HS390Oe9mIRDu4mmIzr1phdwpa2anNVLBB8+KvBXawvM4oBqtGsDfaLNaF3uYbG/zmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgxMJ4ec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE16C606A31F;
	Wed, 30 Dec 2026 14:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgxMJ4ec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4051F000DA;
	Wed, 30 Dec 2026 14:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640937;
	bh=9KIEvbTUuGNhDIj1ofU9b6uIvG2CCiQLdfTth/HuEgc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NgxMJ4ecKIlmOrbL2gDBypDSNNCZY06RzW8gPlCi9h5F/WGkyUmafaP4DX6TqMlvP
	 bprLfubwW16Ujt71XPlTxBLOh4qdPORa+tGpSOoT0uVNSDB3ArSS+RQJpI3849+gox
	 9dQWWoTddjKIdVLZsS79S288/3Hu5IY1djm885cYe8rBh+O/CdNub5CQ8K43DM6cTS
	 yMyiw/vMXGWB8CvFAQSk+gK7au5Ah6QRo6fZcQXS/Qun9CZsDIVBtLEc7y4e6Fe1Ln
	 q6gMkBU/mHY7Nql7H87gaT4fBmiMaIt4euBjunw0pgPETq8001XCspNSc3tPxnmaGR
	 o+RldylaG4MOA==
Date: Wed, 30 Dec 2026 14:28:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: karpacho8@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Kaustabh Chakraborty <kauschluss@disroot.org>, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/2] iio: accel: st_accel: Fix register reads over SPI
 on the LIS2DS12
Message-ID: <20261230142848.658b15e5@jic23-hlaptop>
In-Reply-To: <b72b8bde-dc04-4439-a545-18ddc43eff37@kernel.org>
References: <20261215-st-accel-lis2ds12-v1-0-103b50e633f1@gmail.com>
	<20261215-st-accel-lis2ds12-v1-1-103b50e633f1@gmail.com>
	<b72b8bde-dc04-4439-a545-18ddc43eff37@kernel.org>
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

On Thu, 17 Dec 2026 12:22:03 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 14-Dec-26 23:50, Karp Arabachyan via B4 Relay wrote:
> > -		.multi_read_bit = true,
> > +		/* Address auto-increment is CTRL2.IF_ADD_INC, set at reset */
> > +		.multi_read_bit = false,  
> 
> Sashiko has one remark:
> 
> Does CTRL2.IF_ADD_INC stay set when the LIS2DS12 is configured for 3-wire
> SPI?
> 
> With spi-3wire enabled, st_sensors_spi_configure() calls
> st_sensors_configure_spi_3_wire(), which writes { 0x21, BIT(0) } directly
> to CTRL2 via spi_write() without preserving other bits.  Nothing writes
> CTRL2 again afterward, so CTRL2.IF_ADD_INC (bit 2) is cleared.
> 
> Because st_sensors_read_axis_data() and st_sensors_get_buffer_element()
> use 2-byte regmap_bulk_read() transfers for 16-bit channels, clearing
> IF_ADD_INC causes multi-byte reads to stop auto-incrementing and silently
> corrupts all accelerometer readings in 3-wire SPI mode.  Preserving
> IF_ADD_INC in sim.value (or re-enabling it after 3-wire setup) would avoid
> this.
> 

I can't immediately tell if the issue is related to anything this patch does.

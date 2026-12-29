Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574813;
	b=MtDceehzCKCkO3CC15OuQmevVqKReholUvy14N1FotIgNgV732l7bJ/ri7JmPakfssa8
	 h1zuvkUHoKEqiFBLkbYQWucYi/9LSCscoqoLJ4RRAU917F22SHRET7d56d1RmbJ39ax6j
	 gi93WgYfO+64SUyH5ngVuGvubJGu7McBv3yVxKozgcPv5VtOdnkiNNPtA7E7D5T29jIrn
	 Q98Fuw/KbPEHjVwFecbXJic/Zw6BCrfaHKSeiUTjcnF/ambsjXsXhsyKsZ7f3yKtA7Gyv
	 XCoYYgsp0kvmEQh+fOjNjNvNOnOWbW/BsUiiGN89A8tqSE/KJY28POuSAbFajlZMRxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574813;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r5FQmJvovitOqxoL16DkXddA0ClRWUTnpEZm4qFc42I=;
	b=yvc+ypVcKRhVVbeqIM4gzoo0JVn8ug8/w+PWf+zDumg9iqO6Tjn9F/EJIR5IBH2Hk35z
	 akWfkUr841zWs8xvML5/2ArohKBPZx7bXeKHTklm/RGZmgfGCbZ490yXu66MRkU4l8q8h
	 m+yNGShQFE1ynGs5a2+ow7PAdzAGULL8jxvHOBKBQcJKk6Qbhl1lW4ONbNtePQ9i1WUfq
	 CsowwM2gH2JoeOtdCYqEOFLGlY6Zd7pJiVdRC53mVQ0V4H4+0XmFZaUZf39Y/pRk4yrHn
	 2C8H2Po6oGHiT5BD9R/z/+FREi7A41qkxmvmd/0AGMCbx8d3FU+XRrkohoycHY/GdTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZwP/AmyN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A45606A31F;
	Tue, 29 Dec 2026 20:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwP/AmyN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF7E1F000D9;
	Tue, 29 Dec 2026 20:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574813;
	bh=r5FQmJvovitOqxoL16DkXddA0ClRWUTnpEZm4qFc42I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZwP/AmyNTHKH2SZGRchQ8k5+uOY1g5ykZaQHiwAhKUhnoWuWw1KBwaIZqXrbYwKN0
	 /zF59u3tBOEU2MWMBAp/2akArLpz/zjVhvd1HsMX6S12pfJCoG2AvagkpSgCnusA5w
	 fUsfRfyQtGOiFb5guhKl89J9R+vSxLAojibaHeIpodA4Y3fJ3RVK8tqE3e1JGU45p6
	 Viq3NhU1lZ8WRKkQmRZfx9//bWbdJ+tTJWDdKFqkDAl36iliJdV5FzaGVU0VrDShRh
	 pX7nmq8HRMqaaHlNaTL+qITVg4LOTEHd5odJ5UkVT/hfYBzerL87+Dtr+IK1yZZHwG
	 7N9EEyKLLHk+A==
Date: Tue, 29 Dec 2026 20:06:41 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: rodrigo.alencar@analog.com, George Mois <george.mois@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH v2 07/11] iio: frequency: admv1355: add filter and gain
 LUT support
Message-ID: <20261229200641.19e16a6e@jic23-hlaptop>
In-Reply-To: <20261221-admv1355-driver-v2-7-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
	<20261221-admv1355-driver-v2-7-c8e081967204@analog.com>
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

On Mon, 21 Dec 2026 10:16:02 +0000
Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:

> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> 
> The device has two lookup tables (LUTs) for fast switching of its
> settings, with the entry selected by the ADD_F/ADD_G balls, an SPI
> pointer, or an internal state machine stepped by the ADD_F4/ADD_G5 balls,
> and optionally applied on the LOAD pin edges:
> 
> - the filter LUT, with two pages of 32 entries, each one covering the
>   LO filters, RF band, mixer band and sideband, LO phase and nulling
>   offsets, IF fine-adjust attenuators, RF filters and GPO_F outputs.
> - the gain LUT, with 67 entries covering the DSA1/DSA2 states and the
>   GPO_G outputs.
> 
> Load the LUTs through the firmware upload interface, named
> <iio device>:filter_lut and <iio device>:hardwaregain_lut. Each blob has
> a header with a magic number, a CRC32 and a format version, followed by
> the LUT configuration: the pointer source, the state machine parameters,
> the LOAD pin usage and the GPO output enables. The header is followed by
> all the LUT entries, both filter LUT pages included, so the blobs have a
> fixed size.
> 
> Uploading only loads a LUT, and is rejected while the LUT is enabled.
> Each LUT entry is a preset, selected and enabled through the filter_preset
> device attribute, as the filter LUT controls settings of all the
> channels, and the hardwaregain_preset attribute of the RF output:

This bit about the preset needs to refer to the other control mechanisms.
If it were just about doing things quickly I think we might implement
double buffering but probably nothing beyond that.

> 
> - writing a preset selects the entry through the SPI pointer, and the
>   filter LUT page for the filter presets 32 to 63, then enables the LUT.
>   With another pointer source, the entry selected by the pointer is
>   applied instead.
> - writing a negative value disables the LUT.
> - reading returns the entry being applied, from the LUT pointer
>   readback, whatever the pointer source, or -1 while the LUT is
>   disabled.
> 
> While a LUT is enabled, the channel attributes of the settings it
> controls return the values applied by the LUT, read back from the
> device, and writing them, or running the automatic LO nulling for the
> filter LUT, returns -EBUSY. As temperature reads do not run the
> automatic LO nulling again while the filter LUT is enabled, disabling
> the filter LUT does, if it is in use.
> 
> Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>

>  	  Say yes here to build support for Analog Devices ADMV1355
> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
> index cd707ce06b8e..dcfa547e9974 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

> +
> +static enum fw_upload_err admv1355_filter_fwu_write(struct fw_upload *fwl,
> +						    const u8 *data, u32 offset,
> +						    u32 size, u32 *written)
> +{
> +	const struct admv1355_filter_lut_fw *fw = (const void *)data;
> +	struct admv1355_state *st = fwl->dd_handle;
> +	unsigned int i, j;
> +	int ret;
> +
> +	if (offset)
> +		return FW_UPLOAD_ERR_INVALID_SIZE;
> +
> +	guard(mutex)(&st->lock);
> +
> +	if (st->filter_fwu_cancel)
> +		return FW_UPLOAD_ERR_CANCELED;
> +
> +	/* The LUT contents are only replaced while the LUT is disabled */
> +	if (st->filter_lut_en)
> +		return FW_UPLOAD_ERR_BUSY;
> +
> +	st->filter_lut_loaded = false;
> +
> +	for (i = 0; i < ADMV1355_FILTER_LUT_ENTRIES; i++) {
> +		for (j = 0; j < ADMV1355_FILTER_LUT_ENTRY_SIZE; j++) {

Where possible declare loop variables as
		for (unsigned int j = 0; etc
to keep the scope clear.

> +			if (j == ADMV1355_FILTER_LUT_UNUSED)
> +				continue;
> +
> +			ret = regmap_write(st->regmap,
> +					   ADMV1355_REG_FILTER_LUT +
> +					   i * ADMV1355_FILTER_LUT_ENTRY_SIZE + j,
> +					   fw->entries[i][j]);
> +			if (ret)
> +				return FW_UPLOAD_ERR_RW_ERROR;
> +		}
> +	}

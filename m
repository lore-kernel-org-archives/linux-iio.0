Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574058;
	b=4z24eU0x8TaypqFf/D4omM4WkuPdgFy8j67ePLbz6G1+r1rDjQew9E9+2N0sQ+eQEX6K
	 ACHPDt9sLaqwMOqJcCCJWvOxlZ+xa8tEeB9FtYYJrsiDCwYpfudhl5OQUhdDx2uD94LLc
	 J+rhDcbqjtemLSwF2aXrym4xua/oYY70v80plJvdm9JRWQ6xKUASYZf8chVRymbnuxCZQ
	 dXkCD2xdha7dBVThO9wln+itDuJs76DMMV1lGI/zq81cfWcIBp4//WAXDzWckKp+J6iXT
	 ITcIGiXrDLZx0D2VZzhzYztWrDnf6k9i5qNFOiZ2X06pC8+LOUH83QJoJ20laM6HJEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574058;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iiw2MYcfNsRHZSRQwT415Jz8e3qsKDBIs4hyJRuRiPM=;
	b=v//diYdUtTw6na59ShVz0NRJRvQmSCTd1nhxkbAfQHoc07T+/5lu9Lka9NFMw4dMHKxa
	 FnuQTYw18KSD9jkzPHhfmmCGO54rhBkj2WIMrSUNgqwSlRdi+P/KgW1fM0VTGzTBi4fcf
	 7AQU0CXMzJBIoZKN6CKnuBG0dPPLszsJry99Xuv6Bumh655Y55yWNc3gpPCrHTDx5qo/q
	 J3pvruMVC2UGmIK9y0wbNKS4kVgxCG+iiUYECR14GkdaIgQN/syNKVVOQqujAAkNVGMJ9
	 9O3f2jAGZhFcEqVI0/LEizZxmt/nxgZsRiPP4EQhKT1jk2r1z1JrDscUPEyqiJuiUKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqrwmIqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A36606A31F;
	Tue, 29 Dec 2026 19:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqrwmIqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982D81F000D9;
	Tue, 29 Dec 2026 19:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574058;
	bh=iiw2MYcfNsRHZSRQwT415Jz8e3qsKDBIs4hyJRuRiPM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eqrwmIqTa0ieku/dn/voRqfGsLMJYKeLM0hYvvAuIkCg8xofvPU6H40pur0FUj5rw
	 cZYHwAAtfwHlaKj33VdCj44tY0Pv7FjYY46T7rUFmwYzfuuJSr62p1QXYDFfiyotfA
	 h5h6hNiNgt3VdvHRUujVlH/74sfx1QE7dHZBWRnqr155ElsLWVeuHsl4NLNfzhNBIV
	 5vP7KdwedRdeQ56ya9cKThJGpDiXJsXNAt/7DbF5T7op9suc2E+jOr42TjB+qPuj9G
	 5XyE3V5eIeTt81c6y9+XlNceEidpoLXG1kDhUmljLpc0kBD64RbOyfbIU0izYVQ4DA
	 PMpgxaMi+OkjA==
Date: Tue, 29 Dec 2026 19:54:06 +0000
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
Subject: Re: [PATCH v2 04/11] iio: frequency: admv1355: support low baseband
 common-mode voltages
Message-ID: <20261229195406.72fe99bb@jic23-hlaptop>
In-Reply-To: <20261221-admv1355-driver-v2-4-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
	<20261221-admv1355-driver-v2-4-c8e081967204@analog.com>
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

On Mon, 21 Dec 2026 10:15:59 +0000
Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:

> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> 
> When the baseband I/Q inputs are driven with a common-mode voltage of
> 0.5 V or less, the mixer gate bias and the baseband switches must be
> configured manually, following the datasheet Table 19. Above 0.5 V the
> device adjusts the bias automatically.
> 
> Read the baseband common-mode voltage from the adi,baseband-vicm-microvolt
> property and, when it is 0.5 V or less, apply the manual settings for the
> nearest 50 mV step. The mixer gate bias is shared by all inputs, so the
> property only applies when adi,input-mode selects the baseband input.
> 
> Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
> ---
>  drivers/iio/frequency/admv1355.c | 102 ++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 100 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
> index 6f1104bf09ea..35b01db4c473 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

>  
>  static int admv1355_get_chip_addr(struct admv1355_state *st)
> @@ -1325,6 +1388,37 @@ static int admv1355_get_input_mode(struct admv1355_state *st)
>  	return 0;
>  }
>  
> +static int admv1355_get_bb_vicm(struct admv1355_state *st)
> +{
> +	struct device *dev = &st->spi->dev;
> +	u32 vicm;
> +	int ret;
> +
> +	if (st->input_mode != ADMV1355_INPUT_BASEBAND)
> +		return 0;
> +
> +	ret = device_property_read_u32(dev, "adi,baseband-vicm-microvolt", &vicm);
> +	if (ret == -EINVAL)
> +		return 0;

Use device_property_present() to deal with the optionality rather than a specific
return code. It is easier to read and maintain.

> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to read adi,baseband-vicm-microvolt\n");
> +
> +	if (vicm > ADMV1355_BB_VICM_MAX_UV)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "baseband VICM %u uV out of range\n", vicm);
> +
> +	/* The mixer gate bias is set automatically above 0.5 V */
> +	if (vicm > ADMV1355_BB_VICM_MANUAL_MAX_UV)
> +		return 0;
> +
> +	st->bb_mixer_gate =
> +		&admv1355_bb_mixer_gates[DIV_ROUND_CLOSEST(vicm,
> +							   ADMV1355_BB_VICM_STEP_UV)];

Use a local variable for the DIV_ROUND_CLOSEST() bit so this doesn't end up wrapped
this much.

> +
> +	return 0;
> +}



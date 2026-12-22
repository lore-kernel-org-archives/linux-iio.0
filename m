Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931171;
	b=WRNV0DxyXI/A8ZvkHl0pJEhnWP9UWqlGIfcwac/H+d7Bm5QH0DCjMo2VCm/ESw8nQNA1
	 VEDxuz/ShNzR3qv2yeMCE4wS2H19tOLj8VpxHMZETCFINrpecmPXUy1+dNWn3PrcTu/8I
	 olPnY6GwtPQF0lc0Uxa2hz6DlFTw2nhKbTt+AP8OJ/2tKdoEZhsOGZ9s6DXNLCGXTtcUH
	 eQAqx/3riqX/iDu+5TYNv9hwvTB85XZzyC7aueQYHMwJs0YXxxo3TVu27Yd+rQUNJXcuQ
	 s1oFcPEouZ6qAuKoXF6gV1bVyARJ3RBgMeBjT6s+ilBcQuGdCNKWUVOr5yilrAn93qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931171;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dtb7DVyOc6uxBUC0BiWsMYerfKjg1GTzZhKN55gd5wE=;
	b=VMAPOX3reM4TMQSu7J/CUZWPdhZqwRCrQ8De84qOVuEzG8I8XntL385xXonH40ng+HjO
	 okeGkuasCG7DFE13Q2k8l8bmZK3bFYh5ZNrgWkQRqEn6pDYdYocHCqdO/I4QfCyZ+HP8r
	 wKwv8VVDlGeDLXNacW6J+bhEUC9M2Tz23hLgF3By4C0huuLBPWVBv+QHwIKzm1bqSdtG+
	 xWCM5r39l/XIeIjIYCE5g4vHumOJ+BdaT1kVCup7IqEZDMSJzOhndfHCDCxEZQIshXqHR
	 V073B8Ls8i4G3kHaMCQI8hPULluTVlBvWmf7ItMHcK0p7iV2SRE3SjOH4073NEzp39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR7H3z4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FBA606A31A;
	Tue, 22 Dec 2026 09:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR7H3z4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369E81F000D9;
	Tue, 22 Dec 2026 09:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931170;
	bh=Dtb7DVyOc6uxBUC0BiWsMYerfKjg1GTzZhKN55gd5wE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GR7H3z4bxODoQFUIJ24PpsODUDFhr46EqNxthPfff8vnfsfoMKxKqJNVxZyuWcKxJ
	 n9t2ljmHK51xzESfTZ79tRfxPbMZH4zFwC/1zvK1fMbdyOHZj2f7eZIqcDbVzowDeN
	 Yi5HK45GoGtBuFDb07joTxbwyuY/SmiY7+Hloxy9/9sUpfXBE2xrglT+BQfw3K2H0x
	 A3lvLXuF7Rxp6yJ+iq6u6WiBPUhY/LoawBkdzQsIGyiUxSHOD28Xg6ABjARcWUAeVB
	 TNQubM2I1ZAuG2jVqL5vgPb+t4XdWcKmvTuYFLAKQrT+6XNPls4A9TS7oddJh/Q2N7
	 bAu2F/6BjvcAA==
Message-ID: <299d7acd-d076-4f5c-9fab-c192d092c039@kernel.org>
Date: Tue, 22 Dec 2026 10:19:24 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2] dt-bindings: iio: adc: amlogic,meson-saradc: Add
 Amlogic SC2
To: msingh2127@gmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, Nick Xie <nick@khadas.com>,
 Christian Marangi <ansuelsmth@gmail.com>,
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
References: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
 <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22-Dec-26 10:08, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> The SAR ADC on the Amlogic SC2 (S905X4) has the same programming model
> as on G12A and S4. Document amlogic,sc2-saradc with
> amlogic,meson-g12a-saradc as the fallback, as for S4.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
> Testing: Booted the combined SC2 series on next-20261217 on a Jio
> JMSC200A. Unused clock and power domain shutdown were disabled.
> The Jio JMSC200A leaves the SAR ADC disabled. ADC conversions were
> not tested.
> 
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> review, builds, hardware tests and drafting the submission.
> ---
> Changes in v2:

Please don't send a new version as a reply to the previous version, it can break
workflows and tools such as b4 and may appear obscured in people's mail clients.

Thanks.

-- 
Kind regards,
Joshua Crofts


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041543;
	b=rf60ttnlwxlsE+LwKIST9Q6eTewzp/l+Up4/9+dqo8lcVSjqox7EK5ijsregkf1z3MD/
	 bR4RCwDN6IcBbNJuynGqF+4GmEdqaVsD93LuYcOzkVkovm5W49IGGjskLE4pIgOKX4c/Z
	 l8G4TCDznT4k4BQxgCCiib39GYH0eK30EPC44Cmp4NvEsGJTK6wrjJPbQ8r6KTIbU5vJY
	 GVWIep4qHdLfMefjuiZQ9xqBns55/IgZids1OHSuYLMvuQ3PZ1x3fgPIluR36T0Gt8hrZ
	 2Tp+uVHTZLKQrDOzBBkC4/lkNgY0QjSb0q2Qs6z7o/ODoUojsiwpcnxO4nT+hQTLhPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041543;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qvLJP14s8g120DkEV2KIgmaIAhzeNYcu3DkHyCA78Y4=;
	b=VeeZaMlAIikly/oZZsLpQKgROwBGLzrkrCdgktQuj0BI9usbU0ogvCLbhej7spvnRKQL
	 cdUsy4Mjjz5bjYAeW6yUBc0PGPdpHhbhnwLPGTxoKNET/LfvJ0K6CHg00hbZeAdxvKuoo
	 TaTHUhkZLQMnDpB47Bg794ru0xW68xo1qFBP2atKYCIjW+krUZXJu8BU8/vXAYtfjtyDQ
	 VrdVlOyaxRptXvv8FLaLkKIDqmbcyb1ltMn6IzBH2wf/0GWUoqlkOPC2a829CGqeJEh2i
	 TKMe3G3uP+Ur3drMVfbsuT128HVfIB0r+y8mBbVlzVrWDaUzPFdG4fFi54EutiyjgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKp+lOjo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E7A606A31A;
	Sat, 12 Dec 2026 02:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKp+lOjo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296791F01562;
	Sat, 12 Dec 2026 02:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041542;
	bh=qvLJP14s8g120DkEV2KIgmaIAhzeNYcu3DkHyCA78Y4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gKp+lOjoZLdrVh8HAABRpG65hIIaU+BZrECrwYw1PXZZHI/g71PIDRGY73G3g09dy
	 tknSb4FTlYOJIFI5u68c5zzRWCUln3boPdvel8p1J+3bw8C2Ma5eySlG8LJz6rDvOc
	 uWckQU/8C/Ev5N4hYfNLcZUOeV7hj8/PN2K1WZPrJsb/qukjzisLo3b5BrI1NkglvZ
	 Qx6EoV8vEtx1zsl68+rGKCbHjuYegdWaZlprXyYEnuxBqzPqn669GqLN2c6hXkbvlY
	 +SxarBNyKo/e1FXOAinIwwJedTAmmH3Oa/2NEuFvMq+uZ/S+5NghfWGIWqc5l7KxeJ
	 WvVCkUqElFulA==
Date: Sat, 12 Dec 2026 02:12:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Cc: 3514767322@qq.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, Aurelien
 Jarno <aurelien@aurel32.net>, Maxwell Doose <maxwell@maxwelld.cc>, Joshua
 Crofts <crofts@kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: iio: adc: add NXP PCF8591
Message-ID: <20261212021216.7fa1ffba@jic23-hlaptop>
In-Reply-To: <20261211-iio-pcf8591-v1-v2-1-803462724b7a@qq.com>
References: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
	<20261211-iio-pcf8591-v1-v2-1-803462724b7a@qq.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Fri, 11 Dec 2026 23:21:56 +0800
Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org> wrote:

> From: Miao Tianzhong <3514767322@qq.com>
> 
> Add a devicetree binding for the NXP PCF8591 8-bit A/D and D/A
> converter. VDD and VREF are required by the hardware, so describe them
> as required supplies. The optional external clock input and the IIO

Bindings shouldn't refer to linux specific parts (even though the
directory name includes IIO!) io channel cells matches the term
of the binding property.

> channel cells are documented as well.
> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>

One trivial thing inline. Looks good otherwise.

Might be worth documenting how the channel mapping via io-channel works
given 4 input 1 output that could go in either order.

> ---
>  .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   | 59 ++++++++++++++++++++++
>  1 file changed, 59 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
> new file mode 100644
> index 000000000000..d7aa44361800
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
> @@ -0,0 +1,59 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/adc/nxp,pcf8591.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: NXP PCF8591 8-bit A/D and D/A converter
> +
> +maintainers:
> +  - Miao Tianzhong <3514767322@qq.com>
> +
> +description: |
Drop the | as no formatting to preserve.

> +  The PCF8591 is an 8-bit A/D and D/A converter with four analog inputs and
> +  one analog output, controlled over I2C. The analog inputs can be used as
> +  single-ended or differential inputs.
> +


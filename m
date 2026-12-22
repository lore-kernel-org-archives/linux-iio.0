Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954448;
	b=kDHhAWPwjF9IP5JoacrQr52Ivx9MiFCYmSrSHkhGvDD5CEFeh9VVkBKwYR465udVHutQ
	 AOWjr9mOkZEJHHtVYWokNwZtcqzQyU+opWnuGvtVIO/DcAvltbj8tbf+My25o5rM1UEQe
	 VcaiReu+D/C3+mHmUdOuA0uMviFWLOzg/EIoyMDdeHNgXv5tx/fg28E0qm0/leoSRPFAu
	 RqCbtukxijTsKHq/p9AOuHhjUp0YDEnbFA2F7CrctU6hXD/021fmZF5Oy8qL5/adh0GH0
	 V35CxNXxJ5M9huy1yjRyZac18yUqj8XMU2eC2/UlclhPHeZJno52PionzgvYklkRFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954448;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=auVz0fHI7m06zitcgSWlRN3K+BQcoX7yXyuExBphUmo=;
	b=xbF0iomv8hOsrL6OA6AH1Q8E2mKNvtKn21LTfz4iP1eNrbq7grGuPs45LZ+MHCwVTA2z
	 x5eqxCYzpQTG56RCvG3flAOEKKrh8l6cG031DL/Z/Ck9EsiPVOrbnA7fFmeWeDqXjXa+e
	 eJaYp2YDKOa0z8k7rpTvtMYy3KNzRDSNdwR/F/wka4oRM2WDRUoE+shjg7x79rsRmqT3M
	 ZuJlib/RfK7z/AdKqtuPcuf2Bu4+oftL0WaaN7L7kz+BSB7HBeVQiKkKDWwRzS4gVFGHZ
	 AYUIw2cvf6MGEW3T+hiDC2L2PzWxU8rwIT6h0/6Uw0NDQHfT3byKM9WeNKCwXQX/0bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LapTxoZk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC79606A31A;
	Tue, 22 Dec 2026 15:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LapTxoZk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3CD1F000DA;
	Tue, 22 Dec 2026 15:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954448;
	bh=auVz0fHI7m06zitcgSWlRN3K+BQcoX7yXyuExBphUmo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=LapTxoZkxWKV0TIy3O++Z7LC5IhYoxdWluQwsIR2U3UvcBirsu7U37GMcouvTF3Kt
	 SiBJjPSeJ+VDxJqN3BpwtqCuw0Bsrx4ftAmH7RBxFsHfIB27hlaBTeVn1t5hGPjGCk
	 LAkDZLdjCRbrZDsKMDUzx+9hobhQASPhQxGeNcpLX4CT7bKSq1tAoY5N8wWs00voOM
	 hkkKwNgPdfUVB9VMQbkXZ00sotRAR1FjSoEPKsfGNxYhw/MMmOGyMcK0oOx6kk5Scy
	 QYi1RheAaRnfcsIkMiJtOUzlSaiKpDOFzkXKkbMLv+T7HnsQVMVbQKzBa0JqHA8Kvg
	 syy3GTkFLgw/w==
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: iio: magnetometer: Add Bosch BMM350
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <70715da7ca47cc7e530257effd1f0da98d715149.1797947225.git.me@jakkapong.dev>
References: <cover.1797947225.git.me@jakkapong.dev>
 <70715da7ca47cc7e530257effd1f0da98d715149.1797947225.git.me@jakkapong.dev>
Date: Tue, 22 Dec 2026 16:47:24 +0100
Message-Id: <179795444483.221401.1012248411714220111.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-22 21:04 +0700, Jakkapong Saksrisuwan wrote:
> Add a devicetree binding for the Bosch BMM350, a three-axis magnetometer
> with an I2C interface. The chip needs a VDD and a VDDIO supply, and has one
> interrupt pin that signals data ready.
> 
> Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheets/bst-bmm350-ds001.pdf
> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
> ---
> 
> Notes:
>     AI assistance: a local model (nemochonk-nano, run through the pi agent)
>     wrote the first draft of the binding. Claude reviewed it, added the
>     interrupts property and the supplies, and drafted the commit message.
>     The author review logics and refactoring for readability.


Speaking about this in third person means Claude wrote it, not you. If
you cannot even review such trivial sentence, I don't believe you
reviewed anything else.

So LLM slop?

> +  compatible:
> +    const: bosch,bmm350
> +
> +  reg:
> +    enum: [0x14, 0x15]
> +
> +  interrupts:
> +    maxItems: 1
> +    description: Interrupt pin (INT), which signals that new data is ready
> +
> +  vdd-supply:
> +    description: Main analog and digital supply (VDD)
> +
> +  vddio-supply:
> +    description: Digital interface supply (VDDIO)a

Looks incomplete... and duplicating existing bosch bindings. Why this
cannot be part of bmc150 for example?

> +
> +required:
> +  - compatible
> +  - reg
> +  - vdd-supply
> +  - vddio-supply
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        magnetometer@14 {
> +            compatible = "bosch,bmm350";
> +            reg = <0x14>;
> +            interrupt-parent = <&gpio1>;
> +            interrupts = <4 IRQ_TYPE_EDGE_RISING>;
> +            vdd-supply = <&vdd>;
> +            vddio-supply = <&vddio>;
> +        };
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index db097828036f9..ff1ab117b02ef 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4953,6 +4953,13 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
>  F:	drivers/iio/imu/bmi323/
>  
> +BOSCH SENSORTEC BMM350 MAGNETOMETER DRIVER
> +M:	Jakkapong Saksrisuwan <me@jakkapong.dev>

> +L:	linux-iio@vger.kernel.org

Drop

> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/magnetometer/bosch,bmm350.yaml
> +F:	drivers/iio/magnetometer/bmm350.c

No such file?

-- 
Krzysztof Kozlowski <krzk@kernel.org>

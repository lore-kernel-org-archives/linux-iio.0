Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779515;
	b=n4Tv0IfF00AWWqZ0DpD1gt5WWzHS7pxtU8pV6vxMf13yY5ghSraR5SePetG7WCGPRaW/
	 cYx08QCS9Nq1euQdvwKc5LG/EDc72aFkpGKwCZSQ81ozivHa1ht9R88AdoE4Hm7kXDEEC
	 0VV3oNqfFw6++5rFWHl5mfgsu/JbxuJjQ5wT1ft+20ga3cR0Zab/4I6hvxdKQAw6l4l6l
	 WvNCkTAFCUXp3FLD4kWCN6LdrLGe6WX9JnGSQCuL8R1w6S09ILBCxMM1vfXSeoqC3S06J
	 6T8XmdyM6oWYn3nbmsAo/OfCkpC9qOLwcOvVIXmN4Si8AhqOs3MrAxE2Hg9ItDx+GFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779515;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LwCKu9CjKoO0+arvAuRhk6Ueds2rosRoBNRnprfKyUg=;
	b=DhiSIMBoeUhPFc+o92Zj6wWK8kIcrS1h5JiTSpjHkB0JO+Hq36ONCJHJs29QftmqaS0k
	 +hD5uVFN0Ybd1k8TAaPX7hF/wz6DKAg/3FdZBb+d33Dd4VXCPtQ89tCbZPZ3azKqqE14n
	 uqJ4EYwVcoJae6PO1hsxc07vD5vOGk7CgKBWdHGKgC1OBWvgvCQ06qIe3QWLtUru6kZzK
	 atHdp7AZujhLacHPDZhz+NhOqGKy77BvBYCYBaeK73Ts0h0SMMOxouz7JU3/KaJ6PsWvy
	 vgmZAVQPmVRLEEI8rTMU/kI3b/8q5vjqFmu6tdHvQQ5eV7j8QrEVGclrfGx25WyZJPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/4kjAA2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7514606A31A;
	Sun, 20 Dec 2026 15:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/4kjAA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7AB1F000D9;
	Sun, 20 Dec 2026 15:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779515;
	bh=LwCKu9CjKoO0+arvAuRhk6Ueds2rosRoBNRnprfKyUg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=G/4kjAA2p+o3Opa+soTor3IJ6q1a1fVngUXxFcayJ4F8a9ykz7V2ujPHtRfupPAM0
	 lClz8iMqcn3xss7n251pW70T1IF/Kb9BJg7M7lPncdDrs/O8/XyFLd4azYwvV823FD
	 PEUbDeticIThuH9TntK1Q+aR2r+7FbyZJqFAjVsG4lTeuIieCM0MAmHDgcn1FIq1fU
	 LXT9KfarlswYyMphivpDI7BtCGygVfYcSA8+2okc+78zE4IlNmY/exbbfV8pQ4Qtwu
	 +hLWtFoeOqyGPD791RYpgvx+0K0jb5vXGyUaI47Xn8rJy67B1apUj444UApCtWqIG+
	 A5w1qMRacaqvg==
Date: Sun, 20 Dec 2026 15:11:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, Zhiyong Tao
 <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 1/4] dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add
 support for calibration
Message-ID: <20261220151144.64c99dd0@jic23-hlaptop>
In-Reply-To: <20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
	<20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>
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

On Sat, 19 Dec 2026 17:04:57 +0200
Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
> 
> Document nvmem-cells property that provides calibration data on SoCs
> compatible with the mt6765 auxadc.

If you end up doing a v2 for other reasons, mention the move of
additionalProperties to expected location just before examples.

> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> [rva333: drop nvmem-cell-names, add nvmem-cells bounds, reword commit]
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml       | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
> index 750e1e837fb8..7ca7a8cdce51 100644
> --- a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
> @@ -60,7 +60,10 @@ properties:
>    "#io-channel-cells":
>      const: 1
>  
> -additionalProperties: false
> +  nvmem-cells:
> +    maxItems: 1
> +    description:
> +      Phandle to the NVMEM cell containing the AUXADC calibration data.
>  
>  required:
>    - compatible
> @@ -69,6 +72,19 @@ required:
>    - clock-names
>    - "#io-channel-cells"
>  
> +allOf:
> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              const: mediatek,mt6765-auxadc
> +    then:
> +      properties:
> +        nvmem-cells: false
> +
> +additionalProperties: false
> +
>  examples:
>    - |
>      #include <dt-bindings/clock/mt8183-clk.h>
> 


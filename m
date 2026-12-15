Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361654;
	b=gGmPXNBgEOBdsw1ZojBbxOcoqa9O11gtcS3WxONqKXKEx2Vk8WzQkJB7rlsLqWMmn4Jl
	 3PyTkZE8/DMu6VqHzSk4oX2HG1a3lo6umvezFtnsCF3KfNqyh+hOoiddbDgipdbOCqWl/
	 QqJoItnPI9AabAKmKLKsxbfDtPz3X6xq9pgv1URBoiP5oCFh7K34bfdT9Q4ZRiH3yGOjz
	 PgjaZCZ4nvMg6kf57vpE2DCr7K5ICf4HgP7X+4+3YOz8fmsK0n6JBFao6aKafm72olxK0
	 PzTpNzgR3LdsGBBplguzJkYu5HNaIW+vH66uuRb08NP0c10c5PhpvUHmz4QozltSIHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361654;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ebzc7cmw1eGeDx5/6oEnd1YTVqGNSjkyAnhyjGFKECo=;
	b=Dxyqn/6mkaOpmN53G1Fs2eLHHtivjdcK3e5Kh2JuY7nQtvGIcW8ctV4wanKNwrMeesnb
	 LbmD+zqwygfpZvbMM8pJMLI4YguEUDRN3mp1MeuoBmOu59J/BQ/OfbDI1sNbZTWryKCbg
	 5yWHXydAmUGVZxeaaRNM9fnT0ppHafdcYbzDFpDYha5JNKSfH5TF7wYiwa8G0pmJ96hmr
	 PpCT1iUMGEQueYQjjOlfwl0BcL6ZxDwLpMfjITP2pwUUY07DAWonkDAvVx3m5pVt1Rxg4
	 kfEwrtLQDb+46IuQeutIQh66w8kY9r+1R2WLDivgH/LScjHxat6g4mDo+SJBPN7UW6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qh+FrUGo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDB8606A31D;
	Tue, 15 Dec 2026 19:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qh+FrUGo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E063D1F00936;
	Tue, 15 Dec 2026 19:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361653;
	bh=Ebzc7cmw1eGeDx5/6oEnd1YTVqGNSjkyAnhyjGFKECo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qh+FrUGoKhUUazX1vNd1i2A0564WANNG/sAD0+aalj3XarFUecl/HIgst/D1rO/gP
	 5nyQe1tRBqVuCePW8EbaEZul8GoCoGVo9qv8iC7rPURhYSs9+xCU+zino5/Nev6x8O
	 7VzPg6A0lnOIm23INxgUkchqxJoJGyEat4TLoGE8oxUvOeSEfYyV0FXdcRI9l+HP1U
	 Hv0U2ApSZBxvs2KHdYyXy82UEudzdMUd2VtA+POJhaOO3pMUxfl43YcY2QCi03aiYB
	 nwZn4Xbav2/xXJuudVSnCBtaBaQUfWyC86GXV9QSo8+wpoeBKOc/C00IVfvOy0XS/6
	 j2K6IFhc53w9Q==
Date: Tue, 15 Dec 2026 19:07:25 +0000
From: Conor Dooley <conor@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, linux-iio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 01/12] dt-bindings: iio: adc: add stm32mp2 mdf filter
Message-ID: <20261215-rely-spout-8eac0cf81e3d@spud>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-1-62589170d6fd@foss.st.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="3hKOU+PjM2fQ4QBY"
Content-Disposition: inline
In-Reply-To: <20261215-upstream_mdf_v2-v3-1-62589170d6fd@foss.st.com>

--3hKOU+PjM2fQ4QBY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 06:38:06PM +0100, Olivier Moysan wrote:
> Add bindings that describes STM32 MDF settings to support
> digital filtering for Pulse Density Modulation (PDM) microphones
> and analog sigma delta modulators, on STM32MP2 SoCs.
>=20
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>

=46rom a quick skim, everything from
https://lore.kernel.org/all/20261203-acuteness-front-db9dccc3746e@spud/
still applies here.

pw-bot: changes-requested

Thanks,
Conor.

> ---
>  .../bindings/iio/adc/st,stm32mp25-mdf.yaml         | 343 +++++++++++++++=
++++++
>  include/dt-bindings/clock/st,stm32mp25-mdf.h       |  16 +
>  2 files changed, 359 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.y=
aml b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
> new file mode 100644
> index 000000000000..3e1575ba5bc2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
> @@ -0,0 +1,343 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/adc/st,stm32mp25-mdf.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: STMicroelectronics STM32 Multi-function Digital Filter (MDF) ADC
> +
> +maintainers:
> +  - Olivier Moysan <olivier.moysan@foss.st.com>
> +
> +description: |
> +  STM32 MDF ADC is a sigma delta analog-to-digital converter dedicated to
> +  interface external sigma delta modulators to STM32 micro controllers.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - st,stm32mp23-mdf
> +      - st,stm32mp25-mdf
> +
> +  reg:
> +    minItems: 1
> +    maxItems: 2
> +
> +  clocks:
> +    maxItems: 1
> +
> +  "#clock-cells":
> +    const: 1
> +    description: |
> +      Clock ID from dt-bindings/clock/st,stm32mp25-mdf.h. CCK0 and CCK1 =
can
> +      operate as MDF clock inputs or outputs. CLK_SITFn identifies the i=
nternal
> +      serial clock mux for SITFn, which can select CCK0 or CCK1. The res=
et
> +      parent is CCK0.
> +
> +  clock-output-names:
> +    description: |
> +      CCK0 and CCK1 are optional output clocks, which share the same clo=
ck frequency,
> +      but can be gated independently to save power.
> +    minItems: 1
> +    uniqueItems: true
> +    items:
> +      - enum: [cck0, cck1]
> +      - const: cck1
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +  ranges: true
> +
> +  resets:
> +    maxItems: 1
> +
> +  access-controllers:
> +    maxItems: 1
> +
> +  power-domains:
> +    maxItems: 1
> +
> +  st,interleave:
> +    description: |
> +      Number of interleaved filters, starting from filter 0. For a value=
 N,
> +      filters 0 through N - 1 participate in interleaving. Their samples=
 are
> +      multiplexed into a single channel and retrieved through the device
> +      associated with filter 0. Filters 1 through N - 1 must be enabled =
and
> +      inherit their configuration from filter 0. If absent, interleaving=
 is
> +      disabled.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    minimum: 2
> +    maximum: 8
> +
> +required:
> +  - compatible
> +  - reg
> +  - ranges
> +  - clocks
> +  - "#address-cells"
> +  - "#size-cells"
> +
> +additionalProperties: false
> +
> +patternProperties:
> +  "^sitf@[0-9]+$":
> +    type: object
> +    description: |
> +      Serial interface configuration, managed by the MDF core. Pin contr=
ol
> +      states for the serial interface pins belong to the MDF parent node.
> +
> +    properties:
> +      reg:
> +        description: Specify the SITF serial interface instance
> +        maxItems: 1
> +
> +      st,sitf-mode:
> +        description: |
> +          Select serial interface protocol
> +          - spi: SPI mode
> +          - lf_spi: low frequency SPI mode for low power applications
> +        $ref: /schemas/types.yaml#/definitions/string
> +        enum:
> +          - spi
> +          - lf_spi
> +
> +    required:
> +      - reg
> +      - st,sitf-mode
> +
> +    additionalProperties: false
> +
> +  "^filter@[0-9]+$":
> +    type: object
> +    description: Digital filter path child node
> +
> +    properties:
> +      compatible:
> +        enum:
> +          - st,stm32mp25-mdf-dmic
> +          - st,stm32mp25-mdf-adc
> +
> +      reg:
> +        description: Specify the MDF filter instance
> +        maxItems: 1
> +
> +      interrupts:
> +        maxItems: 1
> +
> +      dmas:
> +        maxItems: 1
> +
> +      dma-names:
> +        items:
> +          - const: rx
> +
> +      "#io-channel-cells":
> +        const: 1
> +
> +      '#address-cells':
> +        const: 1
> +
> +      '#size-cells':
> +        const: 0
> +
> +      st,cic-mode:
> +        description: |
> +          Cascaded-integrator-comb (CIC) filter configuration
> +          - 0: MCIC & ACIC filters in FastSinc mode
> +          - [1-3]: MCIC & ACIC filters in Sinc mode order 1 to 3
> +          - [4-5]: Single CIC filter in Sinc mode order 4 to 5
> +          For audio purpose it is recommended to use CIC Sinc4 or Sinc5
> +          This property is mandatory for filter 0 or filters not used in=
 interleave mode.
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        minimum: 0
> +        maximum: 5
> +
> +      st,delay:
> +        description: Filter delay in samples
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 127
> +
> +      st,rs-filter-bypass:
> +        description: Bypass RSFLT reshaping filter.
> +        $ref: /schemas/types.yaml#/definitions/flag
> +
> +      st,hpf-filter-cutoff-bp:
> +        description: |
> +          High Pass Filter (HPF) cut-off frequency expressed as a fracti=
on of the PCM sampling rate.
> +          Cut-off frequency =3D st,hpf-filter-cutoff-bp x Fpcm / 10000.
> +          If this property is not defined the HPF is disabled.
> +        enum: [625, 1250, 2500, 9500]
> +
> +      st,sync:
> +        description:
> +          Synchronize to another filter.
> +          Must contain the phandle of the filter providing the synchroni=
zation.
> +        allOf:
> +          - $ref: /schemas/types.yaml#/definitions/phandle-array
> +          - maxItems: 1
> +
> +      st,sitf:
> +        $ref: /schemas/types.yaml#/definitions/phandle-array
> +        items:
> +          - items:
> +              - description: Phandle of the serial interface connected t=
o the digital filter
> +              - description: |
> +                  The phandle's argument selects the bitstream on the fa=
lling or rising edge
> +                  of the serial interface clock:
> +                  - 0: rising edge
> +                  - 1: falling edge
> +                enum: [0, 1]
> +                default: 0
> +        description:
> +          Should be phandle/bitstream pair.
> +
> +      mdf-dai:
> +        type: object
> +        description: Audio interface for the MDF filter
> +
> +        properties:
> +          compatible:
> +            const: st,stm32mp25-mdf-dai
> +
> +          "#sound-dai-cells":
> +            const: 0
> +
> +          io-channels:
> +            description:
> +              From common IIO binding. Used to pipe external sigma delta
> +              modulator or internal ADC output to MDF channel.
> +
> +          power-domains:
> +            maxItems: 1
> +
> +          port:
> +            $ref: /schemas/sound/audio-graph-port.yaml#
> +            unevaluatedProperties: false
> +
> +        required:
> +          - compatible
> +          - "#sound-dai-cells"
> +          - io-channels
> +
> +        additionalProperties: false
> +
> +    required:
> +      - compatible
> +      - reg
> +      - interrupts
> +      - dmas
> +      - dma-names
> +      - "#io-channel-cells"
> +      - "#address-cells"
> +      - "#size-cells"
> +      - st,sitf
> +
> +    patternProperties:
> +      "^channel@([0-7])$":
> +        type: object
> +        $ref: adc.yaml
> +        description: Represents the external channel which is connected =
to the MDF.
> +
> +        properties:
> +          reg:
> +            maximum: 7
> +
> +          io-backends:
> +            description:
> +              Used to pipe external sigma delta modulator or internal AD=
C backend to MDF
> +              channel.
> +            maxItems: 1
> +
> +        required:
> +          - reg
> +
> +        unevaluatedProperties: false
> +
> +    allOf:
> +      - if:
> +          properties:
> +            compatible:
> +              contains:
> +                const: st,stm32mp25-mdf-adc
> +
> +        then:
> +          patternProperties:
> +            "^channel@[0-7]$":
> +              required:
> +                - io-backends
> +          properties:
> +            mdf-dai: false
> +
> +    unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/st,stm32mp25-mdf.h>
> +    #include <dt-bindings/clock/st,stm32mp25-rcc.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    mdf1: filter@504d0000 {
> +      compatible =3D "st,stm32mp25-mdf";
> +      ranges =3D <0 0x504d0000 0x1000>;
> +      reg =3D <0x504d0000 0x8>, <0x504d0ff0 0x10>;
> +      #address-cells =3D <1>;
> +      #size-cells =3D <1>;
> +      clocks =3D <&rcc CK_KER_MDF1>;
> +      #clock-cells =3D <1>;
> +      clock-output-names =3D "cck0", "cck1";
> +      assigned-clocks =3D <&mdf1 STM32_MDF_CLK_SITF5>, <&mdf1 STM32_MDF_=
CCK0>;
> +      assigned-clock-parents =3D <&mdf1 STM32_MDF_CCK0>;
> +      assigned-clock-rates =3D <0>, <2048000>;
> +
> +      sitf5: sitf@300 {
> +        reg =3D <0x300 0x4>;
> +        st,sitf-mode =3D "spi";
> +      };
> +
> +      filter0: filter@84 {
> +        compatible =3D "st,stm32mp25-mdf-dmic";
> +        reg =3D <0x84 0x70>;
> +        #io-channel-cells =3D <1>;
> +        interrupts =3D <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>;
> +        dmas =3D <&hpdma 63 0x63 0x12 0>;
> +        dma-names =3D "rx";
> +        st,cic-mode =3D <5>;
> +        st,sitf =3D <&sitf5 0>;
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        channel@0 {
> +          reg =3D <0>;
> +        };
> +
> +        mdf-dai {
> +          compatible =3D "st,stm32mp25-mdf-dai";
> +          #sound-dai-cells =3D <0>;
> +          io-channels =3D <&filter0 0>;
> +        };
> +      };
> +
> +      filter@104 {
> +        compatible =3D "st,stm32mp25-mdf-adc";
> +        reg =3D <0x104 0x70>;
> +        #io-channel-cells =3D <1>;
> +        interrupts =3D <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>;
> +        dmas =3D <&hpdma 64 0x63 0x12 0>;
> +        dma-names =3D "rx";
> +        st,cic-mode =3D <2>;
> +        st,sitf =3D <&sitf5 1>;
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        channel@1 {
> +          reg =3D <1>;
> +          settling-time-us =3D <1000>;
> +          io-backends =3D <&sd_adc1>;
> +        };
> +      };
> +    };
> +
> +...
> diff --git a/include/dt-bindings/clock/st,stm32mp25-mdf.h b/include/dt-bi=
ndings/clock/st,stm32mp25-mdf.h
> new file mode 100644
> index 000000000000..9892266477b0
> --- /dev/null
> +++ b/include/dt-bindings/clock/st,stm32mp25-mdf.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +#ifndef _DT_BINDINGS_CLOCK_STM32MP25_MDF_H_
> +#define _DT_BINDINGS_CLOCK_STM32MP25_MDF_H_
> +
> +#define STM32_MDF_CCK0		0
> +#define STM32_MDF_CCK1		1
> +#define STM32_MDF_CLK_SITF0	2
> +#define STM32_MDF_CLK_SITF1	3
> +#define STM32_MDF_CLK_SITF2	4
> +#define STM32_MDF_CLK_SITF3	5
> +#define STM32_MDF_CLK_SITF4	6
> +#define STM32_MDF_CLK_SITF5	7
> +#define STM32_MDF_CLK_SITF6	8
> +#define STM32_MDF_CLK_SITF7	9
> +
> +#endif /* _DT_BINDINGS_CLOCK_STM32MP25_MDF_H_ */
>=20
> --=20
> 2.43.0
>=20

--3hKOU+PjM2fQ4QBY
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGP7QAKCRB4tDGHoIJi
0jBuAP47D57Ilzkl0yIFJZxihgUvxdWGVar8oPNSHElPHW5lcAD9HbQ5eENnjQ+c
8FnfLTby8eUuhXebhsNL4tyTbTfTLgU=
=bkGg
-----END PGP SIGNATURE-----

--3hKOU+PjM2fQ4QBY--

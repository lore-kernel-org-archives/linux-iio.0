Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692946;
	b=zH42k47xqQZoIMFpWxb9Nd/B2YhAoolMZmxA+FBzvf7HT3rypb810Vz6KVD+o55HSI5T
	 n32e8lnEDRg+IsKpk23sDdGSCJnXFUj1tDBHwp1aczs8+5MORYmCMalS/2VwEf/jK/zt9
	 jgGSW6lW1rwCo35LmfjE9L05ApNFYBrvMCGkDBIwp/xO0cSJ1p/0aJdjZ2vjKuulHt9U0
	 6AxlFhNlg67MiF/Qv7dwS1+aZAaN7brGMtQkkgqrGrg8lKosPOIjFykNEDzvvJW5huZi/
	 dqlOt4j3HokZALvLUGIF1JJMhhrMg8/CXQTuk/ULBFFdBPsLp7X21DqTXiD2BtgCwVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692946;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CWesdIK/jHkrfA52UqsWvg8H1u+pgVvdFZI+SEAhcc0=;
	b=vR+2Ga/OqJyJb48cvdp+CAn24kBcEgG9jnfcPhR6Gt5OmDXh+nSiFzARyV/vaWSrzIts
	 ZWxT4Fb1b7jb8riGG8dYUBWlluN4NiDoJXkIOvs2K/ZyHjkolx/lZH2/iEVCy8U1ZTXec
	 irERWHSdJjbe1eQKMJaokI64+1WnMu1FpWcXSnYN4W8rsuONEaohuuEBYGgq2A+8TiqtK
	 qYJvJTnmfHVG5I2Te89yKrNGShWu8ztE1QjSQzT1OaaKqNFlkmss5YjFJ53CO6BZ3VAjH
	 zJsplN9aTzbbCnivJou45laySwDWt3iydLUWDK/wbsh2kp/pZpB3Ikg3/O5kxY8rwdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRolzWjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7BC606A31D;
	Tue,  8 Dec 2026 01:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRolzWjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 677E91F0092B;
	Tue,  8 Dec 2026 01:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692946;
	bh=CWesdIK/jHkrfA52UqsWvg8H1u+pgVvdFZI+SEAhcc0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nRolzWjmBYCdXxZ8ho7fKflckkS1wSq+O5rN3dPDTYnhJI7jIZ3XDAte8xWDS9pVt
	 GDhcWpg6oyhnzFHAusMp+IuVhlZZ6hbwDr3IL8eKGG6mgasqQE6/H60WiCbHDgC1Lj
	 3ur+MJtmlRcwGBy9rHrWe2N8IojT0uexUf/n5aetps9pY7GNTI26xgHGH1LZEftUES
	 mzitXvMfMqPmqOyY4XriX4Ug9PlbTXCFVsKbPlzRF6Iqj6xZozGdRofh4R1KSgyjM1
	 YOCCcOMuB05YJpcBik2Mztf2GUb6DooX3pGYHcWUROxcIdkFWytDgxcA/ycI944XZq
	 t53NxzuZ6152Q==
Date: Tue, 8 Dec 2026 01:22:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Conor Dooley <conor@kernel.org>
Cc: aurelie.fontaine@tdk.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: iio: magnetometer: add TDK-Invensense
 ICT-1531x
Message-ID: <20261208012218.34a25de8@jic23-hlaptop>
In-Reply-To: <20261207-wistful-richly-31ec85587ae5@spud>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
	<20261207-iio-mag-ict1531x-v1-1-e64942d73e49@tdk.com>
	<20261207-wistful-richly-31ec85587ae5@spud>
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

On Mon, 7 Dec 2026 19:25:13 +0000
Conor Dooley <conor@kernel.org> wrote:

> On Mon, Dec 07, 2026 at 03:17:09PM +0100, Aurelie Fontaine via B4 Relay wrote:
> > From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
> > 
> > Add the device tree bindings for TDK Invensense ICT-15318 and ICT-15312
> > 3-axis magnetometer sensors.
> > 
> > Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
> > ---
> >  .../iio/magnetometer/invensense,ict15318.yaml      | 58 ++++++++++++++++++++++
> >  MAINTAINERS                                        |  9 ++++
> >  2 files changed, 67 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/iio/magnetometer/invensense,ict15318.yaml b/Documentation/devicetree/bindings/iio/magnetometer/invensense,ict15318.yaml
> > new file mode 100644
> > index 000000000000..52bd75bd9921
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/magnetometer/invensense,ict15318.yaml
> > @@ -0,0 +1,58 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/iio/imu/invensense,ict15318.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: InvenSense ICT-1531x Magnetometer Unit

Avoid wild cards.  Sensor manufacturers love to use those 'missing numbers'
for something unrelated.  Normal trick is either to list it when there
are only two supported parts, or jump to

title: Invensense ICT-15312 and similar Magnetometers

which covers anything that might show up!

> > +
> > +maintainers:
> > +  - Aurelie Fontaine <aurelie.fontaine@tdk.com>
> > +
> > +description: |
> > +  High Precision 3-axis TMR magnetometer sensor.
> > +
> > +  It has a configurable host interface that supports I3C and I2C serial
> > +  communication.
> > +
> > +  Hardware-based reset coil mechanism reduces and stabilizes offset shift
> > +  in challenging external magnetic environments, while maintaining the lowest
> > +  power consumption.
> > +
> > +properties:
> > +  compatible:
> > +    enum:
> > +      - invensense,ict15312
> > +      - invensense,ict15318  
> 
> Please note what differs about these devices that prevents using a
> fallback compatible.
> 
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  vdd-supply:
> > +    description: Regulator that provides power to the sensor
> > +
> > +  mount-matrix:
> > +    description: 3x3 mounting rotation matrix.  
> 
> Does this not require a ref to iio.yaml?
> 
> And probably also a default of some kind (or is that always assumed to
> be identity for mount matrices?), or else made required.

It's assumed to be identity as not much else we can do if it is missing.


> 
> > +
> > +required:
> > +  - compatible
> > +  - reg  
> 
> Surely the supply is required?
> 
> 
> > +
> > +unevaluatedProperties: false
> > +
> > +examples:
> > +  - |
> > +    i2c {
> > +        #address-cells = <1>;
> > +        #size-cells = <0>;
> > +
> > +        ict15318@1e {  
> 
> magnetometer@1e
> 
> pw-bot: changes-requested
> 
> Cheers,
> Conor.
> > +            compatible = "invensense,ict15318";
> > +            reg = <0x1e>;
> > +            vdd-supply = <&vdd>;
> > +            mount-matrix = "1", "0", "0",
> > +                           "0", "1", "0",
> > +                           "0", "0", "1";
> > +
> > +        };
> > +    };
> > \ No newline at end of file
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 02015eaec312..cb392c312ec6 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -13995,6 +13995,15 @@ W:	https://invensense.tdk.com/
> >  F:	Documentation/devicetree/bindings/iio/imu/invensense,icm45600.yaml
> >  F:	drivers/iio/imu/inv_icm45600/
> >  
> > +INVENSENSE ICT-1531x MAGNETOMETER DRIVER
> > +M:	Aurelie Fontaine <aurelie.fontaine@tdk.com>
> > +L:	linux-iio@vger.kernel.org
> > +S:	Maintained
> > +W:	https://invensense.tdk.com/
> > +F:	Documentation/ABI/testing/sysfs-bus-iio-ict1531x
> > +F:	Documentation/devicetree/bindings/iio/magnetometer/invensense,ict1531x.yaml
> > +F:	drivers/iio/magnetometer/ict1531x/
> > +
> >  INVENSENSE MPU-3050 GYROSCOPE DRIVER
> >  M:	Linus Walleij <linusw@kernel.org>
> >  L:	linux-iio@vger.kernel.org
> > 
> > -- 
> > 2.34.1
> > 
> >   


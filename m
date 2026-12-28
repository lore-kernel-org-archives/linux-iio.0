Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441823;
	b=ug8zfYSLlSNiJ/G83D1pg5astRwgdBM+PHdkbyNrpA1cKvKemfmj7V2qAtkl5VcP7tLR
	 yWIv9o28XuPWsMAYBQMO+1AtyJ0BK/LFM0Y0/8V1ms8/oSFz1eKEnZx2Wwzr1nYPkhzLk
	 2anA3sDjE2oF9IU2UZuNFQjJq4edsVv6wPjEPF9KTdPeiyCHRwEu7GPVcPI0Gg8BHyMTN
	 KxCAE0GIQOtIrIdq/ba0uuqrnh/p5coK5R2Ud3jT6Ur2xXHqiFcn31J6uhlzoVooN40k9
	 XHT8iOOxdwIau21HPm90db3ZXZg0+Bu10BxG7/A678+3MNrQTQQK3NzJb8OA/NRfdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441823;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H+cLmQmNB4HIt83CKky83usi6dM+9z0eTM7GIldlLoU=;
	b=YGOPCRHvV9y7pnqTPT2kGB0hzN44l9uikGR6Cni8cEI9OV8YWqaoVOpn9CREqfEC1kNR
	 U6tH2BBd+G8QsV7rEDyUl7W7q+jHU6jycAZMT5ozLo0aoGZ9QHsiMJ0nE8L0DaWbe8agx
	 nCXN1SOqisN7DwAakoZafmDACke1e0YaETHjNxuDplO+db5HsHneyAUb6MewjExBmJK8T
	 Xkjwdl4UawzLkXO9ZEH7UQz5cQ70JkqNqCP7QyWPl7KUBoSlcOjFmYZmtkfHwdoBDAFpp
	 MNj8NK0ZDVrM2Be4guKT8fsHva3eqw/GOM6512EMS6Rr11Rp8IHj9kX2O0jYnQfNmnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHFqeDK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D74606A31F;
	Mon, 28 Dec 2026 07:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHFqeDK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360901F000D9;
	Mon, 28 Dec 2026 07:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798441822;
	bh=H+cLmQmNB4HIt83CKky83usi6dM+9z0eTM7GIldlLoU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AHFqeDK1XHjiQGoishTUPj2d/N8bhJP9Q7MqjicbII5vLS6J/EWXbyRvlbuebACEL
	 +Mhl9E+CLMuG7OSo7fkHSqMAO6OxJozPgNAqZi/1MY1A+UkVZBdFktvuOzz/NhE8yz
	 c+XQEQ34FpV72wZx7eMT2pladq83E5KcjcGJ0dLQ/nJjrin2uoakyRYhHaTdJwTCpS
	 7YvJ/MLE8MnuSsA60V/k7kGrKOafGrpUH95rT5Ro5ubtf7zxWvVYutjpkvP3a5EJAA
	 4dw+B1yceML+Evp0Oq4MZoJ6LaqNbb4KvhAjla+Kw+x/ejfE7ZRVCRRNSfJepDdE2I
	 n0RVVPH4wc3Bg==
Date: Mon, 28 Dec 2026 08:10:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "Tsao, Bruce" <Bruce.Tsao@analog.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	"Hennerich, Michael" <Michael.Hennerich@analog.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	"linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>, David Lechner <dlechner@baylibre.com>, 
	"Sa, Nuno" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	linux <linux@analog.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: iio: dac: adi,ad5758: add AD5413
Message-ID: <20261228-rich-opalescent-yak-bad6e8@quoll>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
 <20261220-ad5413-upstream-v2-1-d4ec64d1431c@analog.com>
 <20261220141417.1f5cf5ad@jic23-hlaptop>
 <DS2PR03MB8418C5B40405AB8EC639528AFB27A@DS2PR03MB8418.namprd03.prod.outlook.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DS2PR03MB8418C5B40405AB8EC639528AFB27A@DS2PR03MB8418.namprd03.prod.outlook.com>

On Wed, Dec 23, 2026 at 11:38:02AM +0000, Tsao, Bruce wrote:
> On Sun, 20 Dec 2026 14:14:17 +0000
> Jonathan Cameron <jic23@kernel.org> wrote:
> 
> > The addition of all these supplies made me wonder.  How as the ad5758
> > powered?  Answer seems to be that it is an old binding from the text
> > file days and we weren't too careful around supplies.
> >
> > If these are actually required for the older part, let us fix that up
> > first in a precursor patch.  Given I doubt we have any users in tree
> > I'm fine with annoying those out of tree with warnings.  So make them
> > required if they are in practice required for that device to work
> > (some might be optional, I haven't checked beyond looking at the block
> > diagram in figure 1 of
> > https://www.analog.com/media/en/technical-documentation/data-sheets/ad5758.pdf
> >
> > That should reduce the rules that you have to apply a bit.
> 
> Thanks. For v3 I am moving the supplies to a precursor patch for the
> AD5758, as you asked. From the data sheet, AVDD1, AVDD2 and VLOGIC are
> needed, so those are required. AVSS can be tied to AGND only for a
> unipolar current output, so avss-supply is required for the voltage
> output and for the current ranges with a negative lower limit. There
> are no in-tree users of adi,ad5758, so I expect only out-of-tree device
> trees to get a warning.
> 
> Two questions before I continue:
> 
> 1. reset-gpios polarity. The AD5758 driver uses its own convention: it
>    requests the line high, then sets 0 and 1, so the flag 0 in the
>    example means that a logical high releases reset. The AD5413 uses
>    the reset framework, where the flag describes the asserted state
>    (GPIO_ACTIVE_LOW). For v3 I documented both. If the AD5758 also
>    moved to the reset framework, as suggested for patch 4, then as far
>    as I can tell a device tree with the old flag 0 would hold the chip
>    in reset without any warning, and dtschema cannot check the flag.
>    Is that acceptable for the AD5758, with the binding asking for
>    GPIO_ACTIVE_LOW from now on, or would you rather keep the legacy
>    GPIO path for it?

You cannot change the semantic of existing reset GPIO handling in the
driver, because it will break all users.

New device however should be handled in the correct way respecting the
true polarity (vs logical state of the line).

Best regards,
Krzysztof


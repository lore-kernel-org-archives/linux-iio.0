Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584884;
	b=eFX0Ahkyj78wmFt7KY9wBlfqKWPGVevHnbnKyTN9hcKuwQb3LgmnvoKXOMN5LJWK9ISc
	 2FAA2gewhnJq3Mh5P9Z7wvOFqr5Zk+vycx0iELIl+9pNB201s8/ifGw6Ukoqpl7uLXSwW
	 o5cq6Xp2oIkm+t72qzsn4FaC6bx7daj7OqQlLCl4moE9ZvMBWMWyWemkgA5oVpvMcblH8
	 kIKuLKQxLnTnPUBhQ5wO2X2LjGhRHpnG2sk5Om+U83p4+S9oGxOL2Ba7xQgxAEyE8Rk/0
	 vZ5Pr+ER7H4YFSfUVtFCVtVLP/s/QzX2OWMsbPmQC4IcLxbG/SDFVbVesopPOuvOQ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584884;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AhZvO8Rq+HAio41DwDDJShPxOKTqyfxwjuXXn+S3k6E=;
	b=AXmN0C8BqXY6eI1koeSZtpXkf1rbc/wKn/as5PuBS80p6h2aHIhB/8PQNjnWi6H6gSQ/
	 puYEmE5pXBSkzo0eYxEltaR9gsmImWeuWwZzJ9EqCls4sxJg85QVqspILUjJZZE/FOrXF
	 AYEc3R0+9DSpQd8wbGkid0nkpRsoiitPXYUZ/Rd6VvTiEquRC5vkkH+2RQ1jQ36IxRj52
	 CLlPuDqkZpbtP60aeZsJdKgWMkvelaFp072dQYBR8CA7lhhfNvPdeYci6tOpXszkbkQrc
	 dtp4nRHvb0kdDXoj8FZAzvFTqFWHzsyC3MUUNozBIz4dm+IURVpsQLa6ej8l/g0SLrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enVKxG5p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580FD606A31F;
	Sun,  6 Dec 2026 19:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enVKxG5p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BAB1F0092B;
	Sun,  6 Dec 2026 19:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584884;
	bh=AhZvO8Rq+HAio41DwDDJShPxOKTqyfxwjuXXn+S3k6E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=enVKxG5p2RvGj/2HFJVNqAWQkIlasKL4mZFk46Ds9eC3fPI1FpHTtxsc1iw3CiaVQ
	 Ji7Bgq4yIFsMmiHZPTQKiaDXyTDFi7n8BriSIG0haJPep3v00vvEAX9QGAvadUeSEo
	 Hkvk5G2k5e8O0FCFwCMEFy8TwrEZs9yFxyHafOrIBkMhaQ5dal7Nw11WwOfowpz8Ok
	 7jsMPT90V7RFvfW/gpX+IKkI5f9T2pVw20ISl+nYB1Jdrun/cmGX2FuNtTSm2gbKmN
	 KrxToZ3S6UBMSPU7QYATgrer9RIKeBr+5wkCFUe94/kII4+0HTjBOiq71XbEaFjy2S
	 2vYUzt0eAKmQA==
Date: Sun, 6 Dec 2026 19:21:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, Eugen Hristev <ehristev@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "Nicolas Ferre" <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 00/18] Add thermal management support for sama7d65
Message-ID: <20261206192117.0803a931@jic23-hlaptop>
In-Reply-To: <20261205235620.07b711f1@jic23-hlaptop>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
	<20261205235620.07b711f1@jic23-hlaptop>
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

On Sat, 5 Dec 2026 23:56:20 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Wed, 2 Dec 2026 12:34:38 +0530
> Varshini Rajendran <varshini.rajendran@microchip.com> wrote:
> 
> I looked through the bits that are IIO related and all fine other
> than the sashiko feedback.
> 
> I'll mark the series as needing revisions in patchwork but that
> doesn't stop me picking it up if you reply with why sashiko is
> wrong this time.  It is getting ever better, but still makes
> mistakes from time to time!

Applied patches 1-8 to the testing branch of iio.git.
That means they are queued up for the next merge window and once
initial tests are done will be pushed out as the togreg branch
that linux-next picks up.

Thanks,

Jonathan

> 
> Jonathan
> 


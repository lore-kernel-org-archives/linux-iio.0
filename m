Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312717;
	b=vayR8btR3udGF1ZP90AK/03uP1oKpTj0tRANqkixkhQYi1p8/jEVTkTF//DuqeRJ0vQv
	 qDMn1tbWVVXteOwnIIFZxISyg0Secs4/iypucukphdUFDF0mo7GdTVmZgHv8Pvn61Zq1T
	 AtOIKu84RTpiGr18+PcLjlcvSBHCf150t3/1daEYMVPVKyyXCByAsKMaK6rn6llZfU3e7
	 SGEo+miszha6+a/m7YYaOqyWz6qBQCF2manD7exeBOo91tdLqk7y+Fk9LPXTZNl3/7wRf
	 YeBMWo+mup1gzN9NN1DepU5U02agxIDGdBPf6dw33oTv2+niqosmoQmk7Z2Tsxeb6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312717;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1aFHmEfP6zvC2aluAW3HBmePDbGA0rG97Heewu7HmqA=;
	b=uCXAVb5qABvWmnEU/SKsBEOHE6xkspE8Xs4r7JlVEU9HdOt2Iq4LoHuxneQa460byDWR
	 l0nF/ZnYs3BdH2R8om7QH5wDR0ESgup97LuVm88UlMezzbbthysROHcaO1TlZwNpQ/04v
	 O1NOZ7PtWaVZvTspymaUgb6WR5gIy2YEsz6qo83TZtYWLw9cocnt4OIctWqsNM9BAi0hO
	 wB25B9DLmIU84n26lEDeRVRtt8b89GACY/X6OTsszLt2X1IgUCzxhBWQ6wSdmJantNBNa
	 WjjD2L9REqMwI/Yta6v0KE5usFs9ZbXEyZRRBriky8e5XLw0u41GfH2beaMynOIl5/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOhJg1Hq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DE6606A31D;
	Tue, 15 Dec 2026 05:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOhJg1Hq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30A061F01564;
	Tue, 15 Dec 2026 05:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312716;
	bh=1aFHmEfP6zvC2aluAW3HBmePDbGA0rG97Heewu7HmqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SOhJg1HqwOpXcgMyNkUCEXcqlCb2S3YLo7OmKdUvDfXF4vJDABhRyMpgvGaUAMGLt
	 XvYVSVu37qR1N5uQcKaeSUs2UpjlI0wbwq+LR7aIzDjyMG+gcx0oyqEeQc86CNq/G6
	 zqlwRtxn/y7k2PBBQrC67xMcXJQ3ksy9lnUr4BMLgyXFs/UW15rQFcBc8kG3Zv9AbX
	 TEN1ASnaiv6n5vJFIhpRlzA4BZqHrxrR0uZxi7l+0XONcq3qRPCTLyWZlbLXqh24UL
	 N7xM5NZ7op2bZBbL4nlVgjk1VEE4/taWijI8Lq+Xb1s0iviPQ9kdwsHlYSSSNwUuQH
	 ABclL8vyn+W4A==
Date: Tue, 15 Dec 2026 06:31:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Maxwell Doose <maxwell@maxwelld.cc>
Cc: 3514767322@qq.com, 
	Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>, Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, 
	Aurelien Jarno <aurelien@aurel32.net>, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v3 2/3] iio: adc: add NXP PCF8591 driver
Message-ID: <20261215-antique-unnatural-kakapo-d5feb1@quoll>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
 <20261212-iio-pcf8591-v1-v3-2-ea1c1e66044b@qq.com>
 <DNIVLUZ8KNLU.1124Q1XO25EJX@maxwelld.cc>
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
In-Reply-To: <DNIVLUZ8KNLU.1124Q1XO25EJX@maxwelld.cc>

On Sat, Dec 12, 2026 at 09:57:20AM -0600, Maxwell Doose wrote:
> On Sat Dec 12, 2026 at 9:24 AM CST
> Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org> wrote:
> 
> > From: Miao Tianzhong <3514767322@qq.com>
> >
> > The PCF8591 is currently supported by the hwmon driver, although it is
> > an A/D converter with a single D/A output. Add an IIO driver for it, so
> > that the support can move to the IIO subsystem.
> >
> > The driver is based on the old hwmon driver, which is referenced in the
> > file header together with its copyright.
> >
> > The driver exposes all input configurations as channels: the four
> > single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
> > AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
> > voltage channel; its powerdown state is available as an attribute.
> >
> > The reference voltage is taken from vref-supply; if it is not available
> > (for example when the device is instantiated from sysfs), only raw
> > values are exposed. The optional vdd-supply is enabled when present.
> >
> > The module is named pcf8591-adc so that it does not conflict with the
> > existing hwmon module, which is marked as deprecated in a following
> > patch.
> >
> > Signed-off-by: Miao Tianzhong <3514767322@qq.com>
> > ---
> >  drivers/iio/adc/Kconfig       |  10 ++
> >  drivers/iio/adc/Makefile      |   1 +
> >  drivers/iio/adc/pcf8591-adc.c | 358 ++++++++++++++++++++++++++++++++++++++++++
> >  3 files changed, 369 insertions(+)
> >
> 
> Sashiko has some comments so I'll put them in here.

Author received the email from Sashiko, so no need to be proxy. If you
validated the comments that they apply, just say that they need to be
addressed.

Best regards,
Krzysztof


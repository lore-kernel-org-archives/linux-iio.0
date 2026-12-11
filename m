Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032612;
	b=Kwncp9AazMtR6AQkVUMEsngjCb1FAFv59u9Ghev00NPH5QiJ3yo+N+Fk6y5vaN+SfMU0
	 EAIP85o2/grE7t4Cf5mT0IyVE7DXXQl7cUn4UVwoVQjw41I2QWQsLRgqVgjhxOOSZM+ez
	 U/LgRtfxXWpHJ/ESpEh3EgXTbtuAMTOIcuF9MIq5jqSqJThQhVCD+WN0r1uOPWcqiW+Pu
	 fBVW/FKbqqM0gu4fG6RAJ92zC5GISvbexSvYaxUM56/i91wb78UQk076E6XPrsKuy68Vj
	 AhvuwbcZ0AYunWIGg68goYE/YTumZFwC0n76UZ0YE6+M1vggFnmKVncZrm8VUwOySlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032612;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oNIoTsUXpt7nJgQoyE6/YWw6X3HM6O9eUK10Fo9R3dw=;
	b=Um4Xfn+IDPlnKJXlN/ED81KpKi93jzQEL/8J4IiTnXWaULfFU+CDI82e7vPag3Q+XvTl
	 Ijnb9wTSzSbpVeTWug499BUmk+S+ys5Tno8NUeMhBYpKMNObieGI86Z5LcLXLV+WJU3S7
	 lHlO1CQeQNJ/hoYtkfAIgPDap1M/rwKfIhx3IVCBzTcNLTa2us6zFjNUBcz8t8xOqP1YV
	 X69IHgUZsuxEU/Yq6tbKp6bobxAsCxh89KqWERKzvlMSAZSIOTzHYIsQy/Y5IJHq3Bn4r
	 t6OHhErRy8HljEli0pxjflQIEeM8Vqk7YhSyjcj2mVIeaD6rKl+MyVm+k9lOCM1gZ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/QBgrMp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB76606A31A;
	Fri, 11 Dec 2026 23:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/QBgrMp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5927D1F01562;
	Fri, 11 Dec 2026 23:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032611;
	bh=oNIoTsUXpt7nJgQoyE6/YWw6X3HM6O9eUK10Fo9R3dw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=a/QBgrMpK/1e94XQsmfmPmS3vnACdeNxhuxawR1tbFxzkLeIGdbIG1zwLhxxdqf/P
	 L4PU636itc8jcneQ3qzgM34MWuG27LHAwyAvuAxALWWIXMXzzhp/X2JyzUNdX7LhPW
	 nQAx9eQRik/ocUUI8dOWibBB8Dtjc2bzRs/pNvv4UDYiAeDGw0RGvZ1JCEcP3J+Ov3
	 2eT9RoPWjTRU0/g8dBfnSImp92mahWTpfIlxBT9VPdFz11dJYd0LdzVALY/XhhOI0h
	 jbM6oM9Y/N7tN4fiO8i4z/sE4wY3YALnkZc5EL03bA7+7fYZ6oaMWOaVDAxacijf5D
	 dsVIkBVAdjSTg==
Date: Fri, 11 Dec 2026 23:43:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Petr =?UTF-8?B?xaB0ZXRpYXI=?= <ynezz@true.cz>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Petr
 =?UTF-8?B?xaB0ZXRpYXI=?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH v3 0/2] iio: pressure: add InvenSense ICP-20100 driver
Message-ID: <20261211234324.695f7c3c@jic23-hlaptop>
In-Reply-To: <20261211-submit-iio-testing-icp20100-v3-0-c4491aab3628@true.cz>
References: <20261211-submit-iio-testing-icp20100-v3-0-c4491aab3628@true.cz>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 21:51:35 +0100
Petr =C5=A0tetiar <ynezz@true.cz> wrote:

> This series adds Device Tree bindings and an IIO driver for the TDK
> InvenSense ICP-20100 barometric pressure and temperature sensor over I2C.

Hi PEtr,

Quick process comment first.

Please slow down.  For a new driver wait at least a week between versions.
That will let you gather up a bunch of review feedback from different
folk and address it all at once.  Things remain very busy upstream so
give folk time!

Jonathan

>=20
> The driver exposes direct single-shot pressure and temperature reads
> (raw, scale, and offset) using forced Mode 4 conversions.
>=20
> This is a separate driver rather than an extension of icp10100 because
> the two devices differ substantially: ICP-10100 uses 16-bit commands
> with CRC-8 over raw I2C and non-linear OTP compensation in software,
> whereas ICP-20100 is an 8-bit register-mapped part with on-chip
> compensation, linear 20-bit output, and a FIFO. A combined driver would
> only share basic setup and registration while still needing separate
> initialization, measurement, and conversion paths.
>=20
> Tested on a MikroE MIKROE-5153 (Pressure 20 Click, Rev B) against
> jic23/iio testing with KASAN, lockdep, and UBSAN enabled, as well as on
> a MaxLinear MXL25641-HDK-6 (OSPv2) board (Linux 5.15 backport with
> Device Tree). The Rev A OTP boot path was exercised via out-of-tree
> KUnit tests rather than Rev A silicon.
>=20
> Signed-off-by: Petr =C5=A0tetiar <petr.stetiar@prplfoundation.org>
> ---
> Changes in v3:
> - cover letter: explain why ICP-20100 is a separate driver rather than
>   extending icp10100 (Andy Shevchenko).
> - dt-bindings: reference /schemas/spi/spi-peripheral-props.yaml#, switch
>   from additionalProperties: false to unevaluatedProperties: false,
>   constrain spi-max-frequency to 12000000 Hz per DS-000416, allow
>   spi-3wire and SPI mode 3 (mutually dependent spi-cpol/spi-cpha), and
>   add an SPI example (Conor Dooley).
> - Link to v2: https://lore.kernel.org/r/20261210082543.654036-1-ynezz@tru=
e.cz
>=20
> Changes in v2:
> - Resend with the intended hardware-tested revision (v1 was sent by
>   mistake from an older snapshot of the branch).
> - dt-bindings: document supported buses (I2C, I3C, SPI) and INT pin
>   electrical properties (open-drain, active-low); drop Conor's v1
>   Acked-by due to these description changes.
> - iio: pressure: icp20100:
>   - Drop unneeded <linux/mod_devicetable.h> include (Uwe Kleine-K=C3=B6ni=
g).
>   - Retry the wake-up write up to 5 times regardless of error code
>     (addresses Sashiko AI review remark on -EIO wake-up NACK).
>   - Defensively wait for MODE_SYNC_STATUS after switching to Mode 4
>     standby before flushing the FIFO (per Sashiko AI review; likely not
>     strictly required on the normal post-probe standby path, but cheap
>     and guards error recovery while the 8 kHz clock domain syncs).
>   - Mark FIFO data registers (0xfa..0xff) as precious, mask and clear
>     interrupts at init, enter standby at init exit, log unexpected
>     DEVICE_ID/VERSION, and wait 5 ms after enabling supplies.
> - Link to v1: https://lore.kernel.org/r/20261209165318.3819642-1-ynezz@tr=
ue.cz
>=20
> ---
> Petr =C5=A0tetiar (2):
>       dt-bindings: iio: pressure: add InvenSense ICP-20100
>       iio: pressure: add driver for InvenSense ICP-20100
>=20
>  .../bindings/iio/pressure/invensense,icp20100.yaml |  84 ++++
>  MAINTAINERS                                        |   7 +
>  drivers/iio/pressure/Kconfig                       |  11 +
>  drivers/iio/pressure/Makefile                      |   1 +
>  drivers/iio/pressure/icp20100.c                    | 551 +++++++++++++++=
++++++
>  5 files changed, 654 insertions(+)
> ---
> base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
> change-id: 20261210-submit-iio-testing-icp20100-eba16ea33d1b
>=20
> Best regards,


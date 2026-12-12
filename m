Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115762;
	b=jHf9Xx5ZfbtDmpJu9JtimXiWJgMlm/FUJcrqhinJnt9DTpTAw9e6SpPObyrUYNyAXEu2
	 dt8Lf5kgmrlRpKBZz3CThtj2yCliRd+pxkMaR+ZYzTTOftcUmFSqlHMh8q1HWYN6Ng7YM
	 sO32t0AIseh/N/6lWRVr3nGjTzmOubaVjrMa8QaU3ZSNoh4zl+UtvTGdsvFfBNdOULU7U
	 Vm6TT/MeUmvBURJzswEhdW/a1eI6cwRermuRGtu3V40bjLmdBy4IdWtkQ9id3iNzpiLV9
	 9qtdEJZAKu1GWCu3UCbuQTt4X3mZCO3dfBqmMPoOs0olzHiF/S/qoHsEk1cZ0YOGPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sgy3jjNRksUknuEKo0mS4jyLq7fxYdwmgYOGbDI7i/Q=;
	b=iQll+4OS8CGQCsFvNSGxOisueHzXBZ8T9NjPP5jFsG4tTPouzJ/01uALg3eWfahYyL7C
	 kW1ROasShh+aVLu9ltbS/l/O9hk28lK3b5HN+3wk0j5nkvQSVloFmuK11vyh2IPo8aVeU
	 AafhXW0P8ns9oCRgRcW7dqC9qjM4O534aGXKbUzBgnWF1SERveBAyYSJNibKkIo9iYbqO
	 PZI3huO7Zg0PZdEc5Im7F1EyuOJ6dic8jlebdPbos2CDgBev+fH1JFVzY6rtBHumEUPmi
	 JaGm/x0qLhzGOo1+WlUNtARMwXIooYGGxcu4gi87x02XSIEyiuwq6B8rFn70cwGvwBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iq28hWjD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A92606A31D;
	Sat, 12 Dec 2026 22:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iq28hWjD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4911C1F00936;
	Sat, 12 Dec 2026 22:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115761;
	bh=Sgy3jjNRksUknuEKo0mS4jyLq7fxYdwmgYOGbDI7i/Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Iq28hWjDxYvSc2DwgBdTk1s44HFiT9OmNZmNZqeIyqyd4MFehRFd0ofUiTLOzwjYA
	 n/YuiQxdNfWACyo8E5oRprFX69tMAVkg24tKoOYdritaAZEN505vyB9AgvTReDlHwH
	 PibEoxyfKf7Z7UpxYXrjJIobkCVRXaes3uMGce2twZf7W/SPzxZIw1LfnytW/ZAp5z
	 xk9PC14fFELb8fr5cE8q9VrQa1lHpLe+HiY4GApKJCX8Dju+Gw/7idSzP9NwODYksY
	 rBLCMQZfBm+wu9pr90g1jlD9w3KdwPBftIrDVTrqL4dcRIdMgPty+4Da8p5MWsOc0l
	 FcVrzEHSU0RKg==
Date: Sat, 12 Dec 2026 22:49:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Cc: 3514767322@qq.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, Aurelien
 Jarno <aurelien@aurel32.net>, Maxwell Doose <maxwell@maxwelld.cc>, Joshua
 Crofts <crofts@kernel.org>
Subject: Re: [PATCH v3 0/3] iio: adc: add NXP PCF8591 driver
Message-ID: <20261212224917.7de943ed@jic23-hlaptop>
In-Reply-To: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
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

On Sat, 12 Dec 2026 23:24:42 +0800
Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org> wrote:

> The NXP PCF8591 is an 8-bit A/D and D/A converter that has so far only
> been supported by the hwmon subsystem. As Guenter pointed out, it is a
> pure A/D converter with a single D/A output and belongs in IIO, so this
> series adds an IIO driver and a devicetree binding for it. It replaces
> the earlier hwmon conversion series.

Hi Miao,

Enthusiasm is good, but please slow down.  For new driver (which this
basically is) send on version a week at most.  That gives time for
multiple reviews to come in.  I hadn't finished reviewing v2 as I ran
out of time.

Ah well, I will review this but if revisions are required, wait 1 week
before sending them.  There is no rush as IIO is closed for this cycle
anyway, so the earliest this will now go into Linus' tree is in about
3 months time.

Thanks,

Jonathan

> 
> The chip is still used on embedded boards to read simple analog sensors
> (thermistors, light sensors, potentiometers), and its DAC output is
> useful for setpoints and control signals.
> 
> Patch 1 adds the binding, patch 2 the driver. Patch 3 marks the hwmon
> driver as deprecated and makes it depend on !PCF8591_ADC, so that both
> drivers cannot be built for the same device.
> 
> I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a
> PCF8591 on i2c3, including sysfs reads, DAC writes and a basic loopback
> check. Thanks to Aurelien Jarno for confirming that moving the driver to
> IIO is the right direction.
> 
> Changes in v3:
> - Use the #io-channel-cells property name in the binding commit message
>   instead of referring to IIO channel cells.
> - Drop the | from the binding description and document the channel
>   mapping through the #io-channel-cells property.
> - Add Guenter's Acked-by to the hwmon deprecation patch.
> - Keep only the copyright reference to the original hwmon driver and do
>   not carry over an authorship entry for it.
> - No functional changes in the driver; it was rebuilt and re-tested on
>   the board for this revision.


> 
> ---
> Miao Tianzhong (3):
>       dt-bindings: iio: adc: add NXP PCF8591
>       iio: adc: add NXP PCF8591 driver
>       hwmon: (pcf8591) deprecate the driver
> 
>  .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   |  62 ++++
>  Documentation/hwmon/pcf8591.rst                    |   6 +
>  drivers/hwmon/Kconfig                              |   8 +-
>  drivers/iio/adc/Kconfig                            |  10 +
>  drivers/iio/adc/Makefile                           |   1 +
>  drivers/iio/adc/pcf8591-adc.c                      | 358 +++++++++++++++++++++
>  6 files changed, 443 insertions(+), 2 deletions(-)
> ---
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> change-id: 20261211-iio-pcf8591-v1-1b2894c72a5e
> 
> Best regards,
> --  
> Miao Tianzhong <3514767322@qq.com>
> 
> 


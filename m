Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740252;
	b=GzBPiOK1KVgzLmAGVkiZVRG2N15M1ryPXgBHSKo/46mZRmLXtO7WwsmRL7FCCQjvWlfg
	 5KSvL1vPquZDnya6AReQLfnWZYTFF8QB5yGvsbSd5TOsc6w9a49/LmqCpNs5gKRkabTD/
	 Ikq7emInuKoDf3pdW0CJkM+K8qQE3JyhjK7uF/8RCus3GlYG2jjO8nYFtBsPQxygUU8Fa
	 EwCrvhPOQHOVyzRsFNacFuv3rq5IDZFskPX79HuBU1rfsqYIpJrMsEg9dY4hgqLy/b2F5
	 ceLQxgqOPQfpk0i1Q3DcuEXvV1pUUHSvKZJUJqqy/U84IjO0cmw3wtvEZJQ9Gryz8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740252;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ynUzEb5tUFSCAqoARPwqqJz6/pvQX+bvLIejS4TNsNg=;
	b=Z8bNAs3Sip7BivGGTEAPuieI36zCMrrteEyO6003XT42804OLB4XEuB3odEM+6Y1IluD
	 8hMzcj0ccJ9DGoPYhDUq3SHaEvSpeZCfbrf+hHeN6Rlvhk62x9NpR7lE1yy6scFv5nrKB
	 8lLMsc4S8o3mRyf0YD2MsJNpajonobYRCCClgZ0aBlgXqM0pkMlCZsr6BICbqOW1Z9Aqz
	 JqQQ4oIezMO5iyjyvH2GVugbhpuYrB3mzINfzddijzE7RWoGT1EqPYBTrWqxCgopqAkOW
	 d7A2soaWUZsECDTvR1Sp5DGAd/IEn2nNti58LryQe6lDW/tlxoDYC2EVLkozzJaSmBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXrYlBSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968F5606A31F;
	Thu, 31 Dec 2026 18:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXrYlBSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DFD81F000C4;
	Thu, 31 Dec 2026 18:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740252;
	bh=ynUzEb5tUFSCAqoARPwqqJz6/pvQX+bvLIejS4TNsNg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LXrYlBSFnto4gal1+75GdrIU3mqsf1VWyf7dJeI+xkN72Yww+HrzYntW6CybSZVop
	 RIs9/K55k4gBu/GcLBkKrnoIVA6sKzecwURLj97OeUjP51DtP8ANDl1XEkQpJj3XGZ
	 qJYG9KIYN31V4Mx0fhy254qo8e1d5OJugXTWfsOqjtZvAWkWAsfhzTbo8jnA8AuSkP
	 Zw0/M4BjCQz/qSyZFG2VJ8Ly2Y68JpUA2dKzLvtVwlVBZTUDO7SkRxNMkA3e067Qo6
	 EKsZKEW2+o3BckTBZf7AEJm1Ze3tq+XFqwpa/gYZnnRLw45MlekuIrUwRr6OD7Qhae
	 S7avy6fe68sdA==
Date: Thu, 31 Dec 2026 18:04:01 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux@analog.com>,
 <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
 <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v4 0/5] Add support for ADA4355
Message-ID: <20261231180401.342f4711@jic23-hlaptop>
In-Reply-To: <cover.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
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

On Tue, 29 Dec 2026 16:42:59 -0300
Marcelo Schmitt <marcelo.schmitt@analog.com> wrote:

> ADA4355 (and ADA4356) are programmable transimpedance, current to bits receivers.
> ADA4356 main difference from ADA4355 is the set of configurable transimpedance
> (Tz) options which result in different scaling to miliampere units.

Silly question, but why are we now upstreaming support for two parts both of
which are 'not recommended for new designs'.

That doesn't exclude driver support, but I would like to know a bit more
given we have to maintain this long term.  If there is an ADI customer out there
that cares about having this upstream then fair enough!

Jonathan

> 
> Change log v3 -> v4:
> [device tree]
> - Picked up Conor's tag.
> [IIO]
> - Dropped explicit iio mailing list from ADA4355 MAINTAINERS file entry.
> - Use correct gpio string for the GPIO connected to FSEL pin.
> - Open-coded endian converted MSBybtes and LSBytes that go into device registers.
> - Now using regmap reg_sequence instead of bulk_write.
>   It's not much more compact compared to v3 or v2. Though, it might help regmap
>   know these writes can be run in batch-like mode.
> - Dropped spurious includes (debugfs.h, device.h).
> - Indented register defines for better readability.
> - Revised ADA4355 calibration procedures for error path improvement.
> - Allowed recalibration at same clock rate.
>   If clock update fails for any reason (clock change fail, device write
>   fail, or calibration fail), rolling back to the previous clock rate
>   might not put the device back to a proper configuration. So, return the
>   error code and let the user retry clock/sample rate update.
> - ada4355_state struct fields adjusted to become pahole compliant.
> - Codestyle minor adjustments (mostly line length).
> 
> Previous submissions:
>   v1: https://lore.kernel.org/linux-iio/cover.1795003864.git.marcelo.schmitt@analog.com/
>   v2: https://lore.kernel.org/linux-iio/cover.1795816065.git.marcelo.schmitt@analog.com/
>   v3: https://lore.kernel.org/linux-iio/cover.1797961545.git.marcelo.schmitt@analog.com/
> 
> With best regards,
> Marcelo
> 
> Marcelo Schmitt (5):
>   iio: backend: Add calibration source interface
>   dt-bindings: iio: adc: Add AXI ADA4355 IP CORE
>   iio: adc: adi-axi-adc: Support AXI ADA4355 IP core
>   dt-bindings: iio: adc: Add ADA4355
>   iio: adc: Add support for ADA4355 and similar ADCs
> 
>  .../bindings/iio/adc/adi,ada4355.yaml         | 106 +++
>  .../bindings/iio/adc/adi,axi-adc.yaml         |   1 +
>  MAINTAINERS                                   |   7 +
>  drivers/iio/adc/Kconfig                       |  11 +
>  drivers/iio/adc/Makefile                      |   1 +
>  drivers/iio/adc/ada4355.c                     | 814 ++++++++++++++++++
>  drivers/iio/adc/adi-axi-adc.c                 |  66 ++
>  drivers/iio/industrialio-backend.c            |  28 +
>  include/linux/iio/backend.h                   |  22 +
>  9 files changed, 1056 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
>  create mode 100644 drivers/iio/adc/ada4355.c
> 
> 
> base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a


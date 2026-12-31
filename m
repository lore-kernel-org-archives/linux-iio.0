Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726176;
	b=QEeIF6HaUb8RbIKEQpD0Bx6SznjWsQ24uCGEmszEgKaVKdd7IjSAmqbUxmfAce2FGNFW
	 z70fJnX548Y4g8fHXX0puk5Ite+YOraK5pifd1se8VhdSETtvk8fymV098nff3BuowUHC
	 EGPzss5K9SHh1bYYKFpLVSDtmKH6Np7T+7REMjdoIZYuFCwgQOFQjD2iUlLlmBwKfpFEf
	 mpx1Z+3jOwhWn00carakxzIC06VctoR3mPzixXja49PqMUTWKqpzq9FGTp2fUaqz+hy5J
	 cXfmbhon0oydF/BYJJAZoCjpM4mNzlyWgud/1y97vXsJrPm03m33EdFpIY5IuvHAFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nbPIEcPVHJ+XLZ6HHm4fkVfLotNFeEvJq+dLCuezrBs=;
	b=5GOMgzUmXC2VnTr37NCmxfFQzejlM2BumDPTAIfo72/1zQthcBln6JOg+eLmaJk2E/C+
	 5oqqRDjIYaO35mfX35KJSeWS2T5E1Fnhy2LB3N/XgYuT/K5SY8BH6n+dW1apdq7b7vejd
	 UcRdgkG5MpucNK6xdcK5UAehCWQbEguvRbHHbPBBkfRtMIde7X3iS51e/zE3kKrxMNyCU
	 MjJJHP3qsqRApPIcPXUkNWa7w7iFJ4v/+6DY7UKPq5ZbVFJVGcLBdgnM39Z0GeT7DxNgG
	 xcxzaZUjOycqlUbPFHmlw+FZhlcY0np8mwXg8GEhT43j1vuqjBQlXNMVegQa7OfHMLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmzlgQAH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E233C606A31F;
	Thu, 31 Dec 2026 14:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmzlgQAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F5611F000DB;
	Thu, 31 Dec 2026 14:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726175;
	bh=nbPIEcPVHJ+XLZ6HHm4fkVfLotNFeEvJq+dLCuezrBs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jmzlgQAHm6+Qp8hIQQU8XKMzQM3zRQcEFz2vCt/9qlmmNt0OU+5qFLnSVDMtF2gJS
	 RtOyhy/DhK/4a1WerRHUv7pnIcl+GkuQX8t2U2yaCdE7IGwsH2QPi7RJxf/6zIra1d
	 TLqc5ldeUgQ03g+XkaxZ636okPYXZZKjh6qtVFJjREx9VdPt4bNGq4MEnjZKLIXy9N
	 /tI//YMZQZ2A+vXepQK/Ga8a+diUlYLQpfayZyra/3MmqMPUXcw0P7lQWnX0VhKcAW
	 NwxUKzNJ1ycqdnOh+5R203HKmt0mUMQjIywwPfqBAJcAOVbk0TdVJMMbN/REWIeo0p
	 QLsKv+laT2Nrg==
Date: Thu, 31 Dec 2026 14:09:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iio: magnetometer: Add Bosch BMM350 driver
Message-ID: <20261231140927.253cbd6a@jic23-hlaptop>
In-Reply-To: <20261230095035.33492-1-me@jakkapong.dev>
References: <20261230095035.33492-1-me@jakkapong.dev>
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

On Wed, 30 Dec 2026 16:50:33 +0700
Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:

> Add a driver for the Bosch BMM350 three-axis magnetometer on I2C, and
> add the part to the existing BMC150 magnetometer binding.
> 
> Direct reads of X, Y and Z at a fixed 100 Hz with two-sample averaging.
> Compensation uses the Bosch SensorAPI v1.10.0 fixed-point arithmetic.
> 
> Tested on a Raspberry Pi 4 (5.10, compatibility build of the driver) with
> a DFRobot SEN0619: probe, reads, suspend and resume callbacks, remove and
> re-probe. For the same raw samples and OTP words the output is identical
> to the Bosch SensorAPI, on all three axes. Not tested: current
> kernel, DT supplies, I3C.
> 
> Changes in v2:
>  - Patch 1: add to bosch,bmc150_magn.yaml instead of a new file, and add
>    an I3C example (Krzysztof).
>  - Patch 2:
>    - Renamed masks, ODR table, regmap_bulk_read() for the OTP, no chip
>      ID check, no DMA-safe buffer, inlined small read helpers,

Ah. That wasn't my intent. It can still be useful to do an ID check, just
don't error out on failure to match. Typically we do dev_info(dev, "Unknown chip id\n")
or something like that but then carry on.

>      dev_get_drvdata() and pm_sleep_ptr() for PM, SPDX line alone for
>      the license (Jonathan).
>    - Range check in the Q16 division, length check in the regmap bus
>      read (sashiko).
>  - PMU_CMD_UPD_OAE is not needed: the ODR and averaging are written once
>    at probe, with the chip in suspend mode, and apply when it enters
>    normal mode. The command is only for changing them in normal mode.
>  - Restoring the configuration after a power loss on resume is left for
>    a later patch.

https://sashiko.dev/#/patchset/20261230095035.33492-1-me%40jakkapong.dev

Has some feedback. Some of it is roll back from error which is only
necessary if a repeat of what ever action got us to the error will not
correct it.

The one about committing staging registers looks interesting but I didn't
dive into the datasheet to check it.


I'm not bothered by the power management one.

Anyhow, please take a look.

thanks,

Jonathan

> 
> v1: https://lore.kernel.org/r/cover.1797947225.git.me@jakkapong.dev
> 
> Jakkapong Saksrisuwan (2):
>   dt-bindings: iio: magnetometer: bosch,bmc150: Add BMM350
>   iio: magnetometer: Add Bosch BMM350 driver
> 
>  .../iio/magnetometer/bosch,bmc150_magn.yaml   |  24 +-
>  MAINTAINERS                                   |   5 +
>  drivers/iio/magnetometer/Kconfig              |  11 +
>  drivers/iio/magnetometer/Makefile             |   1 +
>  drivers/iio/magnetometer/bmm350.c             | 902 ++++++++++++++++++
>  5 files changed, 942 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/iio/magnetometer/bmm350.c
> 
> 
> base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a


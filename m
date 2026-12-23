Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046575;
	b=JKf2T2tdt5WzleNzqbQrYBcttfcmuGUZ9iL8hpnb/dQy5X6TYT0ALRk/vPnMMB98Ud1q
	 ZwUPq7fpy3i4kofuf/DXpmFme7Y/kdeT0wHKp2gZ0V0287uKeh2D74RTbU/MqGQNvcjNN
	 uWvzK1zSKHw1+CEVRNpvdbNAUpI/bx5OM9ZPqoW7AxW9A1q36b7sgOaXy7URnt5tjE44f
	 qj0KVVlp5hfyZA6zYEPHg6fBt0buE4SjDc92JlbgP6euqODoI1vJJ3Oklv8mmmNI6myO4
	 72/pAbSXueveflXmFE4wOJpQB99s+bgPajfWVfTPqsQKf31fZPfNCC1KT+CUhlAhJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046575;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9ElSiMYTrlMkB/IViNtxlN5jki9nyaTfRclTPoeZwKc=;
	b=kUVvLAmhe8qmWSOFGw4xVej/76xN1dTlYty2doJl77jO2H6nyA3mNzkOaPuibiJp0PbS
	 1r7G0mVsWPxtr96crz3U32ypIEo+h8mB4GwOKDoKyYYwb0HuQyw0Zmy2kmATCVLhWlIjM
	 WpflOKF1/1e+d81JvNLciraVgF0E85ZUVW/P7nd8MR812JdPn5+TPIp200a1agRGJZtLt
	 UmeIUqonS/Yu1GKzYJ3tckTWfScywTAWLnSE59ZZenAfLXk8wVfsSt6H6zbBmup+K5s5f
	 l74dFb865776NudimrveWzr2ymLq64x2qFu4Z3pYxRR9J0mzv4GvmHlFO3dGNOb7XRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQSEpCRz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F50606A31A;
	Wed, 23 Dec 2026 17:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQSEpCRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CD461F00ACA;
	Wed, 23 Dec 2026 17:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046575;
	bh=9ElSiMYTrlMkB/IViNtxlN5jki9nyaTfRclTPoeZwKc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EQSEpCRzwAJZRqNlyuvuwMUcH0s0Eh+Ypi902codsCMBcXJecfogCBiap5OjjxmFN
	 72kMSAb1YjD+9IXs7FSsIB9AhdfN58EELFlOCJbiR1XQzZMk5LwvIOgNz0nCDjuw3B
	 i5gC8Uv2lNyhPfzCCidVnNtvGAtuf4XlxvAt1DXYRAV+YVgEEarx6FNecn1QFa0BmU
	 QaPFPfDKzRwXh+kqixV0Qa3JkbnYdGQudO9Wf616fHQISPGTZcW5dzGtRyECVT+AF1
	 t5Or9UPlaUlKNEn8g2Z8erQ25kVO2+vKEjLU/C4BIsZOZR2KIX7cr2FPbT6UCba24b
	 m2f1P9Iq9eeNQ==
Date: Wed, 23 Dec 2026 17:22:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Cc: nanami@yosoro.hk, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siratul Islam
 <siratul.islam@linux.dev>, Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?=
 <u.kleine-koenig@baylibre.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] iio: imu: Add support for QST QMI8658C
Message-ID: <20261223172244.07797042@jic23-hlaptop>
In-Reply-To: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
References: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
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

On Wed, 23 Dec 2026 18:28:14 +0800
Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org> wrote:

> This series adds Device Tree bindings and an I2C IIO driver for the QST
> QMI8658C 6-axis IMU (3-axis accelerometer, 3-axis gyroscope, and die
> temperature sensor).
> 
> None of the existing drivers under drivers/iio/imu/ or the QST
> magnetometer drivers (qmc5883l, qmc6308) match this chip: the QMI8658C
> uses the QST/FIS2108 register layout (WHO_AM_I 0x05 at 0x00,
> CTRL1..CTRL9 at 0x02..0x0a, contiguous 16-bit output registers at
> 0x33..0x40, soft reset 0xb0 to 0x60, and coupled 6DOF/accel-only ODR
> encodings).
> 
> As an initial driver policy to keep the shared 6DOF ODR table, both
> accelerometer and gyroscope remain enabled while the device is bound and
> are read via I2C direct-mode transfers; hardware FIFO buffering and
> runtime PM are left for follow-up patches. Tested on a Raspberry Pi 4B
> over I2C (0x6b, REVISION_ID 0x7b).

All looks good to me, but I'll let it sit on list a while so others
including the DT folk have time to take a look.

That may or may not take longer than normal at this time of the year
given a lot of folk are on holiday for next few weeks.

Still lots of time as this will be 7.6 material anyway and that merge
window is in 10+ weeks time.

Thanks,

Jonathan



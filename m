Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213164;
	b=5fDmAMQbsHDdNAi+eA9EyWxcCD7zVeATHEhoZxPjnX5YASJbKQt3QkGCEGDbmJF1S4pP
	 flKjXogClEVI3BUAESCfAgQ1phlZ8Osje9jDLVbJHMjtMLEESWnMmSWfjvEMlcd5FDYNs
	 uvhDu8Iy+oMs2q/L5iwkEUtxFLdSTA8tZjQKSy6biuaf+FkPnWWUjaSHFoA0G7OJkPvHr
	 LBC235lgpFtCGKrsM/vKpcTp92vlT6J/QoP8XEWBwc2NN3AtYqhvKl8xZwTyPGUOVv3Wh
	 CFbHQfUOyIQMqXAjx/8wmAEDhaIoU57bIVhZ8Q0k6XYla5H1sjDZJu4DOw7W1wDPlgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213164;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B6mYu19Q8xTJSfWY4n0xIj+d2BOh/cFo3grejNXlgtI=;
	b=HP79BOyUQbYVh38lqmHFcyfQBqyD00y/mIZ0BFFMM/nSFoYj3XWuBzBPhXbCm8HhhTZI
	 lWvmpWoG6504M+Oym2kntkltkb1ntLB1Og/GbeuNmFNZM/PUIWNev+gFMty2zGz57ln0D
	 rbMqvw+9zmBxidLQCBsaSipsMmnzt4x2ZEv2iFMUJKGySy7hIh30fcGCpR1SNFyzUv8Io
	 KonL8iMaUl4S1RV5W6RfHRyVZYsL2n6QUU9MDI57pz1h2QPowr1WD0uK/6FJvj2jguc/d
	 iLYOPgweF+kSYMFBtB8QtJ7VfovOEnvHvoxoOQ5cxJ2h5OhMCG88dtvhRtZGx2r3gpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WV+v1S/B";
	arc=none smtp.remote-ip=91.218.175.70
Received: from mta0.migadu.com (out-70.mta0.migadu.com [91.218.175.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB341606A33D
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 12:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB341606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WV+v1S/B
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VwRWmv3gD3X8VNZvVOx1TMgAqcjTg1vwCpi4SPDftBg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796213162; v=1; x=1796817962;
 b=WV+v1S/BIviAVUbZvzd+N0Rwu1Z6A0i3HysnF/AluFv7I9uRTr+xYv/JJugzkM4YRhKUmyqT
 21BJkMYUbUQg2VLObTGRK2UAyIa7B3SgCwJxGEO+MCgqAKvKILSWnGBM79seBwHjuTqObxYHKMl
 HPYZFDgzBsV5Upfu3+VksoJk=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0b01119e1f5e2393;
	Wed, 02 Dec 2026 12:06:01 +0000
X-Mizu-Trace-ID: 0b01119e1f5e2393
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 12:05:52 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, maxwell@maxwelld.cc,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH 0/2] iio: chemical: Add driver and bindings for acd10
Message-ID: <20261202120552.GA687317@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1795326744.git.akhilesh.patil@linux.dev>
 <awQHSgDkBlsOyuPP@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awQHSgDkBlsOyuPP@ashevche-desk.local>

On Mon, Nov 23, 2026 at 11:28:42AM +0200, Andy Shevchenko wrote:
> On Sun, Nov 22, 2026 at 06:30:43AM +0000, Akhilesh Patil wrote:
> > This patch series adds support for Aosong ASAIR acd10 CO2 (Carbon
> > dioxide) sensor driver in IIO subsystem. 
> 
> There is no answer to the question "Why a brand new driver?"

Sure. Will add a section describing it in v2 patch series.

> 
> > Patch 1: Adds bindings for this hardware
> > Patch 2: Adds driver code for acd10 under drivers/iio/chemical
> > 
> > Quick overview of acd10: 
> > - This is CO2 sensor based on NDIR technology.
> > - Can measure CO2 concentration up to 5000ppm
> > - Supports serial interface over UART with 1200 baud rate. 
> > 
> > Datasheet: https://www.es.co.th/Schemetic/PDF/ACD10.PDF
> > 
> > Protocol: 
> > acd10 defines 4 types of UART frames - read co2, get software version,
> > get instrument number and set single point calibration.
> > Frame format: fixed header, length of data, command code, Actual data,
> > checksum. Response from the sensor follows same format. 
> > Total length of each tx and rx frame for 4 commands is fixed and defined in
> > the datasheet. Driver uses this information to write and read from
> > sensor for each command over serdev interface.
> > 
> > Testing: 
> > Driver is tested on Texas Instruments am62x sk board with sensor
> > connected on UART5 on 40pin IO expander. Additional 3.3 to 5v
> > bidirectional logic translator is used to interface with 3.3v IOs of
> > am62x. Values are read using iio sysfs interface. Also I have blown into
> > the sensor to observe sensor output increase due to CO2 in my exhale.
> > Waveforms for read co2, get sw rev and get ins num commands are
> > validated on logic analyzer. 
> > 
> > Slight deviation from datasheet: 
> > For command get software version, datasheet mentions frame length of 16
> > bytes including D11 reserved, however it is observed that sensor sends
> > 15 bytes with length field 0xb (11 bytes of data), but actual data is 10
> > bytes. Hence, this is handled in the driver.
> > 
> > Driver supports reading co2, getting sw version and instrument number.
> > Single point calibration and preheat implementation is left for
> > future contributions.
> 
> -- 
> With Best Regards,
> Andy Shevchenko
> 
> 

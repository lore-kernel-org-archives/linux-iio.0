Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506050;
	b=Ly4yxWeRHeaWEgojWJsnFHWQUByvLqAysT28xUed3IpVkannl9mLGMLV+WQ44JCrjcWt
	 Cn7qaaJoIkJO56R9r8Bt1eS1vlvPZk9azCeMDatVAhc+HY5byRGzhvkCYvfWs0DYXdO+1
	 tLFEA8ft43uiSuz9UYDOvrQh5cjkaIbQhUIB0wezFyy9HMurWeIXA1OqjbxRJTqvi8ieF
	 EMs34S2fRLlW9CoWePj62sIdZtBXUUe8ThRl2iZpkHoc3+h+ICqm0TyrOKEXTTpG+K84a
	 JqtY3gl3pCIKbxlUTOfpwKqfxdmXwi5qddkZXjBSnk5bm4TkWoFScwlJo2wgMWPmxhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506050;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vnZRYoyEwxm88MlFk0bVIGOJ/5/xacBDYvkfoRaFwZc=;
	b=SKa5F68VplCIMX4YrDuxEgjrpkWggOXdbO9jWhgIx+SR9xWrjguVlWZWsTyJaOYtbb0I
	 /Seatoz/u0n34jFIcTwlpD/mVxSvu0TGBDsgfSc9hAUyJQeJALJeg9/7bmK1mDZ1znrfg
	 7eOoxbEJ1wjVRm/TErgKO4gNIH/rncd1NTaADN6EfjBNZHISV7xaEd7rXfGvwlnbanoVu
	 PFph0tLpVTYuSuWtz6ReSbL5vulgxw6Oxp2CHGbIzFZ38+6RsVGHZi2Shu1a5P+qt6p+h
	 VxY91bXAiGyur8f409oRhIC9qScoriVinxlSopx/z9nBuzbwpxxC1FS1ffPYdzDujxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU069QlT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954AE606A31F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 21:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU069QlT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D51E1F0092B;
	Sat,  5 Dec 2026 21:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796506050;
	bh=vnZRYoyEwxm88MlFk0bVIGOJ/5/xacBDYvkfoRaFwZc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IU069QlThmEAjYebL1HoIaWfRHLvrVBQHC6qZCf+rqS9u5xq+VA4A24fifCkI0knz
	 Hx3IxR6DFrcA49iQYEaNMFjnHED6ujU9YAsRDJJAA+3Ejf1Rhq280ZKh66S9qc5qex
	 A3n9Sl1UMxb+Z/dsXm6BJ/gF2p5qT8P/IhvMi7d4jYH5JEpeEG5D0bcm1kCt4yq4Qd
	 M9fH5ghWSmQKuMBOkX8voPBTJbzpYDT05hJ+KIhgalqT1Nj0Z9xqNvTUv76+7iHDkE
	 WIwgMprnLGrZatlSDMVbsTFoTIAUzRUi8lCExOVxdlBPqq1x6LGv9zZQBKiDtCJn+V
	 EgbGkp4gloS1w==
Date: Sat, 5 Dec 2026 21:27:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Mohammed Rayan <mohammedrah1289@gmail.com>
Cc: linux-iio@vger.kernel.org, Lorenzo Bianconi <lorenzo@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [RFC PATCH] iio: imu: st_lsm6dsx: Add ISM330DHCX 4000 dps gyro
 scale
Message-ID: <20261205212724.0ef361e2@jic23-hlaptop>
In-Reply-To: <CAECerH0bCh8Td+c6+O9oOv-pO_KEgPq8eccdD6t1ZxeH92qNeQ@mail.gmail.com>
References: <20261129195658.198953-1-mohammedrah1289@gmail.com>
	<CAECerH0bCh8Td+c6+O9oOv-pO_KEgPq8eccdD6t1ZxeH92qNeQ@mail.gmail.com>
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

On Thu, 3 Dec 2026 23:16:20 +0530
Mohammed Rayan <mohammedrah1289@gmail.com> wrote:

> On Mon, Nov 30, 2026, Mohammed Rayan wrote:
> > Is checking the OIS state when selecting 4000 dps sufficient for
> > this driver, or should the range be restricted further on boards
> > where a separate auxiliary SPI controller can enable OIS later?  
> 
> I ran another test on a Raspberry Pi 5 with a SmartElex ISM330DHCX
> on I2C bus 1 at 0x6b, using the RFC backport on Ubuntu's
> 6.8.0-1056-raspi kernel. I used a test-only debugfs hook to set and
> read back the OIS control bits. The scale writes went through the
> normal IIO sysfs interface.
> 
> With CTRL7_G=0x05 and CTRL1_OIS=0x00, selecting 4000 dps returned
> -EBUSY in all three attempts. Each I2C trace showed a read of
> CTRL7_G and no write to CTRL2_G. The previous 2000 dps scale was
> preserved. With CTRL7_G=0x04, the same request succeeded in all
> three attempts and set FS_4000.
> 
> This verifies the driver's primary-interface guard against real
> register values. Auxiliary SPI was disconnected, so OIS data output,
> auxiliary-mode rejection, and later enablement by an independent
> controller remain untested on hardware.

This all seems fine to me, but I haven't taken the time to understand
the subtleties of that OIS control bit restriction.  As such I'll wait
for Lorenzo to have time to look at this one.

Thanks,

Jonathan

> 
> Thanks,
> Rayan


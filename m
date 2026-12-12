Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797068836;
	b=hUE8C8zZ7iTzQtQNZBSMoBogH6FyFabQugXflEIi+kdRRvu2NFPvXIpOGgtU2u4Ycn4T
	 rxMzv22pLJN3VMuvnNctxfYP07+Pwe8yxmEOgtjUOP2nT05XnW5uLLO0V+zWwlDSp0oHh
	 rBrFbRVnzHNbrURbnbHv2xR9yI/XNw+RZliq+T4wVi0CQjqGq6jtC70o7mlyNllVV1gwq
	 sK4QZ3Y9x1DGLTOjUiPvVCxd7jx75IMwxVx8tkeOveKmufiZW0SFHxz2j8iXmKYLNnDXK
	 zy+haFXGhOT6t62vcXoYDfWssAxKUH3wQ+WiY2Bq0dFN4K/aG1GjEbprtlxXJfOj/IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZJCLVqrb20DxxiUDXsiqRiRPsWH1jcF58J55L4V3HOw=;
	b=p8azEZuYHP5PPcemddaLmMCKIl/cL9vnUVpr+U+A4LXuqI2aHLp578EpXPX/5tdVm2Yb
	 uq+o6m2P5q7hUwZnvrEUiBsm1Cg1BNtEMO7Wj753x+WrU9CxSWlL8kCEumGTMnftJbIEN
	 y7teotGcuUA+3PbOEkTFfgFYqy62kHTdEzJJZ+j3BfulyS1ULpEjlXO2ogEQcVvzco0hc
	 xTmWLyoa2i51wcgjZLHKk+Mq5BZYuX9YOCCASO495mHfUShpX1jRsN6ELM8P+Z85Is8pM
	 CI3gMqEuoDmEM8hpbXz6KmkKUHNxpMl+zz5YM18tHUKbVgyzM2CgYE+Kc1UMC9GWzAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=dionne-riel.com;
	spf=pass smtp.mailfrom=dionne-riel.com;
	dkim=pass header.d=dionne-riel-com.20260707.gappssmtp.com header.i=@dionne-riel-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hc3Shxf0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBFC606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 09:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dionne-riel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dionne-riel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dionne-riel-com.20260707.gappssmtp.com header.i=@dionne-riel-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hc3Shxf0
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so14119251fa.3
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 01:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797068834; cv=none;
        d=google.com; s=arc-20260327;
        b=nBmX876IPlnBbUgktMZZq+Ltm8a9RnGS4OR0xI1kKaGwQCDZeqlx4gjCuYb0nN4DGj
         3/7jLOI9KKfmT4YXSHMl4jcb1P7vk2pQzai7pRDSQlvbQUSHkGn7s1utbl85M8Fxt0do
         6CoZT030SXT5xQMRtoPNDxaVXETsRCQJX4ZBReqDL1MIUiprlJnxkKPOu/88Wz5qFaJX
         49U9xC+lWP3giJZa0/+iAwcjuL+9IArE6t4UjUhl0+Aup24i/Xl/dQnuU65fexEVdIr0
         i4j/ZqMYgaw4qL4ct+go31MjnsZdkYK9z/Y9Iia9jCL1nBLwlEP3A96fvOJltZaGNAK4
         zCKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZJCLVqrb20DxxiUDXsiqRiRPsWH1jcF58J55L4V3HOw=;
        fh=scUE/Eok4P+mYIe1XZr+a4jv9wDyWlEW0nfX17YaHIU=;
        b=LMpelmQAePbcNlSmy/rDlPH+Z50gGwZrX9+NzQQYMBgpZK/HT2dYbaMt4trm9XtJKz
         e70K0dP1thRHuWDeLgzC2z0CYtHfz0SaMiuzDMOuCKm/Km2DtA8vNN3yIyGH57Od1wNO
         N2CS0XdvLv2/vK1+2FW/Jps6vT7XlhBBvkfqvP3PCUYJW84p0ljxVNooCnrqkUaOOfEF
         JRSlK6zlXCFsjMWOjCXcXrP/QffzgF5Z4iStJKSyHFwDwEtDS+ZE+jzsVccFkTNUE7si
         9XmCeev6czLaAOn7Nw2IYywTnsr5UiEOz0EKFmHyHtvNfpB0DaBKpD/w3fhL+p0LH06u
         TH8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dionne-riel-com.20260707.gappssmtp.com; s=20260707; t=1797068834; x=1797673634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZJCLVqrb20DxxiUDXsiqRiRPsWH1jcF58J55L4V3HOw=;
        b=hc3Shxf0KOEAqPtM7cyZLX9c7b424MNkCDZsC1+EP8ah9JlJrhHyqEMXKjgYtmtTLP
         tWPrJLFX98Wha5hSpXUd4R1Ez6vZWnXoLNYybfoeNEhhDjaNz7sXfLms69yH+pzjLRT8
         ctnzZYg+cf5/eRfasKD8BZBO9gzKaEKhuJdJrqPGHgXf5vqa8r5h3p/Inp5wekx25h0t
         +byMNymD5zoNXzzxPllT7EnhoyWV8d6JOU3KI+HT/iQyX9yG/I3JtWxIq7eSy4WK8hNW
         pAQiVIyIJHUATS/XShEZBDJe5JXmAV42xqRliXBABS4uoha07qlvC4mKdM5kxjn8HEK7
         DQmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068834; x=1797673634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJCLVqrb20DxxiUDXsiqRiRPsWH1jcF58J55L4V3HOw=;
        b=J7w2TPf5jh3C3JV4nN4V71n6+BYtnkuAKgSLkJR+P1Lh33E3Vijt9d6xL5Lpkw9zfU
         mFRIr8BmYLFRgJD0GFnfseLsK44v+WCuQYxZGR9kmSWPCE36YOkNlpb2XxptVfCsUnS7
         UwlxYef4+LSzvfXdUDuwR9oucM5+mFe3dxfRTkUkSVseG9CjgAr0z87F+HtVfx+ENvkO
         ltT2qFIswkXRe8w1FV47l2WvGh2EZ9T32OzeEWTChOcWAisZl9WmVwiPXQVCDUPxfaq8
         YiJLV/pc58TleHpTRQ0k2HzZ/XMznj5Sc/smLT2v6t6gHpgoPIj7UmBQYvd5vo9bBUaC
         dB5A==
X-Forwarded-Encrypted: i=1; AL+hErGwfwlA6HFBrck6aLYXUrQf1jFKwrIynfmSZvbFUHEhppDE6JfZlVFrUUYikGAwtB7jnYgEtg+Eqyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRuRT24cwtkGfxA4OM7lpFisXDB3n3MgWEjfQ0MNI7jkTDGO6C
	hd6qEH0fnO+R7U9Wyusdu94p2H5EWkFrLgcM/EHMBcZsQvAJrB+xCGeBdnHUaYSRyPQKWycuBmv
	PHTqiwLg9mYAJ0GwJh/wkBefwcS76oD1XkqRWlPME
X-Gm-Gg: AZFdTZc5sDGFhrrjPeNx5bAdHWkV3VRXU4ZHW1uNFJsRUeDyS28h1DIem8i42U58wCM
	vyVM5hlqVgmMfbFjaSRgxN0cOzXnOExfSukKILLPxahDkhV2KNo1gAzGZlPowKDUtqgaphG06mb
	9AdbVdkTa5liJYfqsJqhmxps7WMUhTjlu+m97o4/GZ5eUrxofOv4sM6917Ipgqef4ThasCyZDx6
	9jI7S3vV8kYlZlzKH43CTZeKWk2ftaSboRv5y1k9c9hEAwzT9qyVn7fdUcxEfawS3K3RTV2hWY8
	5m4lLIZMhVZOP2Yj17Au0/cE6FGBdoWEz86aSgvCp11oHl7x6kexA+xcuxxtbVz4b0BL+7RHyOR
	VTrDMxs2MuYTZNRU5e5GcyU3gtr/wr1vkElcTRLkKIvxfvCoiLfKPfG+lv7G0E2KjW6DkhQ==
X-Received: by 2002:a2e:bd11:0:b0:3b0:4025:bb03 with SMTP id
 38308e7fff4ca-3b45ac201c9mr2656561fa.16.1797068833914; Sat, 12 Dec 2026
 01:47:13 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260928210648.17166-1-jwuerz@gmail.com> <20260928210648.17166-3-jwuerz@gmail.com>
 <20261019030725.72670a4f@jic23-hlaptop>
In-Reply-To: <20261019030725.72670a4f@jic23-hlaptop>
From: Samuel Dionne-Riel <samuel@dionne-riel.com>
Date: Sat, 12 Dec 2026 10:47:02 +0100
X-Gm-Features: Aa3M54rt2DUsm_h9BuVytHJXjQiFG2MeDJ3uSc-0LyIZxD-P5vqL8PWwX5fUZ2U
Message-ID: <CAN1fySVKOxgjn_rH5MVaFCVd4gjb30fFd-NmwADD+5dFQjADug@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] iio: imu: st_lsm6dsx: Add ACPI ID SMOCF05 for LSM6DS3TR-C
To: Jonathan Cameron <jic23@kernel.org>
Cc: Jared Wuerzburger <jwuerz@gmail.com>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

In the interest of transparency, and for future reference, I, the
author of this trivial change, Samuel Dionne-Riel, was not =E2=80=9Cassiste=
d
by=E2=80=9D an LLM while authoring this patch, now making its way toward th=
e
mainline kernel tree, despite what is claimed in the commit message.

On Mon, Oct 19, 2026 at 4:07=E2=80=AFAM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Mon, 28 Sep 2026 16:06:48 -0500
> Jared Wuerzburger <jwuerz@gmail.com> wrote:
>
> > From: Samuel Dionne-Riel <samuel@dionne-riel.com>
> >
> > The Minisforum V3 and V3 SE tablets declare their ST LSM6DS3TR-C IMU in
> > the DSDT with the hardware ID SMOCF05 instead of SMO8B30, so the driver
> > never binds and the accelerometer and gyroscope are missing. The
> > Windows driver (version 1.0.4.3) binds the LSM6DS3TR-C to both IDs.
> >
> > The device has two I2C resources for the same address; the I2C core
> > uses the first one.
> >
> > The vendor-specific SLA0/SLG0 matrix methods in the DSDT are not parsed=
,
> > because SLA0 is not usable as a mount matrix as it is. Its X and Y sign=
s
> > are right, but it also negates Z. It follows the Windows sensor
> > convention, which reports Z =3D -1g with the screen facing up, while
> > iio-sensor-proxy uses the same X and Y signs but expects Z =3D +1g in t=
hat
> > posture. Applied as a mount matrix, SLA0 gives correct screen rotation,
> > but iio-sensor-proxy reports the tilt inverted. The actual mounting is =
a
> > plain 180 degree rotation about Z (-1 0 0; 0 -1 0; 0 0 1), with which
> > orientation and tilt are both right. As for SMOCF00, the matrix is
> > therefore provided by the systemd hwdb instead.
> >
> > Tested on:
> >  - V3 SE (Ryzen 7 7735U, BIOS 1.03) with this change.
> >  - V3 (Ryzen 7 8840U, BIOS 1.06), kernel 7.2.7, with this change and
> >    the stock firmware tables. The driver binds to i2c-SMOCF05:00, the
> >    WHO_AM_I check passes (0x6a), and both lsm6ds3tr-c_accel and
> >    lsm6ds3tr-c_gyro are registered. Screen auto-rotation and tilt work
> >    with iio-sensor-proxy and the matrix above (checked with the device
> >    renamed to SMO8B30 via a DSDT override, i.e. the same
> >    ST_LSM6DS3TRC_ID driver data).
> >
> > Closes: https://github.com/mudkipme/awesome-minisforum-v3/issues/2
> > Signed-off-by: Samuel Dionne-Riel <samuel@dionne-riel.com>
> > [Jared Wuerzburger: rewrote the changelog with test results and the
> >  mount matrix rationale, converted the entry to C99 initializers,
> >  dropped the mount matrix patch]
> > Assisted-by: LLM
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > Signed-off-by: Jared Wuerzburger <jwuerz@gmail.com>
> > ---
> >
> > Notes:
> >     Jonathan, the full DSDT excerpt is in the cover letter; a Link: to =
the
> >     series (or b4 shazam -M) would keep it reachable from the commit.
>
> Ah. I was working backwards in time today and applied a patch equivalent
> to your patch 1 from someone else.  So just this one applied on top
> of that.
>
> Sorry about that!  I tend to work backwards when I'm way behind as
> a lot of older threads have already resolved themselves :)
>
> Thanks,
>
> Jonathan
>
> >
> >  drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c b/drivers/iio/=
imu/st_lsm6dsx/st_lsm6dsx_i2c.c
> > index c4097ce2bf..11e5ec3798 100644
> > --- a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c
> > +++ b/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c
> > @@ -145,6 +145,7 @@ MODULE_DEVICE_TABLE(of, st_lsm6dsx_i2c_of_match);
> >  static const struct acpi_device_id st_lsm6dsx_i2c_acpi_match[] =3D {
> >       { .id =3D "SMO8B30", .driver_data =3D ST_LSM6DS3TRC_ID },
> >       { .id =3D "SMOCF00", .driver_data =3D ST_LSM6DSO_ID },
> > +     { .id =3D "SMOCF05", .driver_data =3D ST_LSM6DS3TRC_ID },
> >       { }
> >  };
> >  MODULE_DEVICE_TABLE(acpi, st_lsm6dsx_i2c_acpi_match);
>


--
=E2=80=94 Samuel Dionne-Riel

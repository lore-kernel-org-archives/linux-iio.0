Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798526307;
	b=EDzV8W/Cy9YxPfCbNT3T+CQRA8e3ujm9sqamBoulbfWNEsBbfy2dWrHvkJRsAt7xYm16
	 fO1Be1gVbz5BfPn3gEz7ilEH+ie6vKXD71/DU2RfrtGG7eZYmqIbx7pbeNRSLvJNn+jo/
	 5TkF2Tk8JJTf7H8J3qwdoczo9FGd9gHniMoog3Q/s+gs7ft04iGDESqsArlXhLGH/lcy7
	 KsfM7z4tUfPKUCRXoA7FE+f9w+/2m64pI8xyYcdwziJxY7MT3rvwwMV3oEQMFIkPVHKk4
	 FcER59yTxeyB/q7JK+H0wkikXnpCS4mJOvQQxROGFMZgHYaUJlO55+P65GFQBkVfIYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WcJtC/t/SkzehX0fv8mm5y3NvzT96KbUtIgpz//Ati4=;
	b=vtZC7zGrWQy8lyIR7dvPm3RGu1u6LTtMT9PCQqpCWPivkU+5Mmnb+6CODY7R3cUFM5gD
	 ucvgmeZWNTrNReXI0ODWPsm8021n73835eX2HC2vCK6vr/r41/HmS54wbRYINq1AO4VfO
	 aosVE8wJAmQDXhkmFd55T+kgXynqgn+Nl9V2exU6Nk+/wOHIHXt9XpPaqWCAbuXhnvnL1
	 7PDS8pEgy8wWvR6nKpVOnR2tzapZ00RK0mVaV7Q+PwVI31CtY0ANpw9xSu5m3oq23UBMI
	 hVlXkTUqceLmt1pdap81cxv/hr5XLtlG1jxWhK2Itps1SXjhaCQzXRkGxDCKOix0ncQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4b+nssM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB65D606A330
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 06:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB65D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4b+nssM
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c31049793dso40472541fa.1
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 22:38:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798526305; cv=none;
        d=google.com; s=arc-20260327;
        b=CkXikRlEdvTEFJfVJVIYI8jJCHpzSq51aFNaoSY2Cr9hqtmkPGuv2SDg531OKjZQq2
         qqZqj3ZrFuGyHve0mYBtbbE3KgJW4xxRstfwr9kNZpBCayBvwmyOuqxeZvnV4wINGS9I
         1v0bL/mdBDx6SCZoNJHWjEyRLPDW6UjeFDotLtV9SI95vHdHApXfhtnNa0T0WYq9u5UY
         MQOwgfb2fPaQrW3vuu8L/QIKcMdnsLeURY7bBJ7UOWwaiSo1MX+OAazxu8tDqp7YiyjP
         3aWpb+dx57yFbxW7g485BEdlForVnch1VeVb9ftZbQzDHiPguqD3oA5VPgNMVIQAGHbk
         /56Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WcJtC/t/SkzehX0fv8mm5y3NvzT96KbUtIgpz//Ati4=;
        fh=rAjw9u2iuydxBkygkqqKBmI1PNWKVmnTpUW9UwZtsiY=;
        b=j4TrkQpW75lEP2cZwd1j7KmTCJRXNy9R+LELA16J83hA/UUiPV86MrmZYyJV6zcdxZ
         Zl0DMMcw1rwitw4XfbznclwUpcbK9bfE0EBFADIzS89ppR4Say1pDK9pReJnBuZLpfQJ
         Auf6XNn141+G73MNR+kS+3D65Z4ifOS+4qYE6mUZP2AIlkO+rEIfICxLnO8booJ40Dqs
         9NWZWvGYOo4NpyIlopfINi2QeGkEOVPLZ3RfkpehGSXgoiYSp7TH75RniAoxnBQKjoJU
         oqaPi9i2juW2b1Kztr8G5QgwubXNCI4aEDs4QfmLIv/cVuPcW4skcpYPRzrAKtAPg+pt
         HF3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526305; x=1799131105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WcJtC/t/SkzehX0fv8mm5y3NvzT96KbUtIgpz//Ati4=;
        b=s4b+nssMDYcwQ3alNpg3qfR8x1AxdTo9dd+Hg30GxWEiMtBCC1J5O6QsF+FQcOYyxr
         Av6mSvtBfYT+r48Ya6Dw5z1sNFAEkutQhAcdlX++o7M9QsMmlAbZZhxUi203NTf5eAFi
         kg7mYFFqi16ll0f349TDDwBC2L6p8y+iYOnYAEwWjO09H0TWnPgwBhITPcMeNwKlMV19
         62ecuw/3Jzx6KrFYZqBp+5Jqe5NnwPeAdF1Rf2HqeLMYVQe+qTeoYqQ7f9tcCW55aaUe
         0pcT/LiiO7I9qt9vEV7ZTYVovBnY/8igMN8owpGnFVeMzge9r2OWg7CLaAH1Vs8BtIRS
         6cpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526305; x=1799131105;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WcJtC/t/SkzehX0fv8mm5y3NvzT96KbUtIgpz//Ati4=;
        b=M8+17KnmFnoeeH42Lup2UNnHbyxDAk6XZr8z4gtIRNcxE2jRPiHmrafk2oOwihSmpT
         hOvffLLnN4Zzg5GKUZfA0x+HFRNn9Fe1zJKEHl6o56kCIfHXFEBWDHjUKh7e/Hl5M6sI
         lENnnzPs4Qr/W0rIn724u5jsy38aH7SMpveVcP/4g4/HgHiR1A+AYcnGPgYaB2H+cWzE
         3mcPtfrABkRI2Esff+VxTk2yW0E1d38M58/AKwcv0Q7oHQbo/9nHmInhOClpPQR5G0dr
         dQvtUX4ym2wI0dMS2Mfk8yvFO+hAGKYplWBLRJyF82g4jSRo6vxVYaWLxLJTvf/TPpfb
         51Ng==
X-Forwarded-Encrypted: i=1; AL+hErFXYcchEDLJThGUF90BFQK2GX1k0ATTKCvV7URp3dAd1ksWju5vWc9zccPQyFL2MRCSg30JVtoDuhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq7qVXc0rpHKZ/NoWYrrV4szrrU8TeaI28eZZoUmR5ArnGQrY1
	pMSZe7KKVUJl60pnVk2JbffFSxDKZdeIMCdWLljuGB68QxdI6MG6tFnue1+7NpKHlOaDaPMeyTC
	SPIHn9LUN/aJG+1oKBI8K2nV6aSWq4jQ=
X-Gm-Gg: AZFdTZcyHsAfzfdGM9miPR9jL4Eg2kG9rQRl+bpoZ4bHACYkb2JCmLBpuXPYrj22lJt
	VRUPnYiyaenUXpncV5tNFu9W8HsR6ZF9sWr7iqX22q6TaWrRMM9DKQkbFzvWrnNalw8UdKx+OAe
	lXkf9Z3YjZcy+sBUuZ9DLFpnoaqzjPdn1GxBcr5jNj+Y1/QM5al7evmWEjixAy5suEBlLTAHf1b
	+wlmUH2sSzESDVE+TTtAzcA1xRVNYdU1OcC4XFTbOU66uhwM/Y7D6LYYNxqSRRSEv8YPuAqtEvn
	omCxnR+Ll2oNpp9pMpwXABW0QDK8e3czsORYXFlpEN0Hx8eLgzymA/q13+qVd/7hMBm4xdhamQx
	M+S16dON2VOCP2gpgyIShpT3boSF+pnQhA+u+pmjOhv1pKo9OzmIy6fAA3fhfdKEbfXNU9vDRiP
	q7TxkrtnlzjfkOLwLLHwpXtm5YuJiBL6FIsluGKtxPBmyy5XusqLvniQ/ytAdb
X-Received: by 2002:a05:651c:a187:b0:3a3:3170:5420 with SMTP id
 38308e7fff4ca-3c2518f43c0mr60720051fa.3.1798526304514; Mon, 28 Dec 2026
 22:38:24 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
 <20261225122054.64442-1-zichun.zhang.dev@gmail.com> <20261228171516.40bc89b3@jic23-hlaptop>
In-Reply-To: <20261228171516.40bc89b3@jic23-hlaptop>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Tue, 29 Dec 2026 14:38:13 +0800
X-Gm-Features: Aa3M54rBA7sB4aBkTG5163C_dvt-cH4B3ck3ZRy5uYWllSek9N0NBcwPLFD3r8g
Message-ID: <CAHp7He4hhGUDAKDZRGeeFprXwjP7MR-PTP-8TH6FUGyTdzbsAg@mail.gmail.com>
Subject: Re: [PATCH 2/2] iio: imu: Add initial support for Bosch BMI423
To: Jonathan Cameron <jic23@kernel.org>
Cc: jagathjog1996@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

Thanks for the review!

> Sashiko made a few comments, in particular around enabling the supplies.
> For a first driver keep it simple and just do devm_regulator_get_enabled(=
)
> for them before accessing the device.  You may need a sleep if the datash=
eet
> suggests some time between power up and device ready.

I'll enable both supplies using devm_regulator_bulk_get_enable() and
add a delay before the first register access, based on the typical
power-on time of 1.2 ms specified in Table 2 of the datasheet.

> This is a fairly complex device, so we need to be a bit careful that we d=
on't
> wall ourselves into an ABI corner.  In particular the FIFO framing.
> Thankfully it seems that this particular device just fills in repeats of
> earlier sensor readings if a given sensor is at a lower ODR than the maxi=
mum
> one across all sensors.  To me that means we loose little by keeping this
> as exporting a single IIO device, which makes things simpler than some ot=
her
> IMU drivers!  So I can't immediately spot a problem with what you have he=
re.

Agreed, a single IIO device makes sense here.

> A few minor things inline.  A nice simple starting point for supporting t=
his
> device. If you plan to add more features feel free to add additional patc=
hes
> in v2.  That probably won't slow me down in taking this one but might sho=
w
> any pitfalls that lie ahead.

Thanks for the suggestion. I'd prefer to keep the initial driver
simple and add more features in follow-up patches.

> > +#include <linux/regmap.h>
> > +#include <linux/iio/iio.h>
>
> why the iio header in here?

It's not needed here. I'll remove it in v2.

> > +#define BMI423_CHIP_ID_REG        0x00
> > +#define BMI423_CHIP_ID_VAL        0xAB
> > +#define BMI423_CHIP_ID_MASK       GENMASK(7, 0)
>
> I'm a great fan of using indentation to make it easy to tell
> that we have different types of define. E.g.
>
> #define BMI423_CHIP_ID_REG          0x00
> #define   BMI423_CHIP_ID_MASK       GENMASK(7, 0)
> #define     BMI423_CHIP_ID_VAL      0xAB
>
> Note the reorder to have the field (which is defined by the mask) before
> the value that can be found in it.

That makes sense. I'll reorder and indent the register definitions
as suggested.

> > + if (raw =3D=3D cpu_to_le32(BMI423_INVALID_SAMPLE))
> > + return -EAGAIN;
>
> Sashiko wasn't happy with this but I couldn't follow what it is going on =
about.
> Perhaps it will make more sense to you.

I think Sashiko was concerned that if the upper byte were
zero-padded, the invalid sample would be read as 0x00800000
and would not match 0xff800000 before sign extension.

However, sections 5.6.1 and 5.6.2 of the datasheet specify
that both sensors provide sign-extended 32-bit values. The
valid range is 0xff800001 to 0x007fffff, with 0xff800000
indicating an invalid sample.

The current check should therefore work as intended. I've
also explained this in my reply to Sashiko.

To avoid confusion, I'll remove the redundant sign extension
and use the following in v2:

        u32 sample;

        sample =3D le32_to_cpu(raw);
        if (sample =3D=3D BMI423_INVALID_SAMPLE)
                return -EAGAIN;

        *val =3D (s32)sample;

I'll also add a comment explaining the hardware data format.

> > + return ret ? ret : IIO_VAL_INT;
>
> Elivis if you want to do this,  return ret :? IIO_VAL_INT;
> Though mostly I find it more readable to just do
> if (ret)
> return ret;
>
> return IIO_VAL_INT;
>
> as it  makes it more obvious there is a good exit path!

Agreed. I'll use an explicit if statement for better readability.

> > + if (FIELD_GET(BMI423_ERR_ACC_CONF_MASK, error) ||
> > +    FIELD_GET(BMI423_ERR_GYRO_CONF_MASK, error))
> > + return -EIO;
>
> Probably a good idea to decode the error and print something if we ever s=
ee
> one. Might give a user an idea of what broke and whether it is recoverabl=
e!
> Particularly wrt to configuration errors vs fatal errors or the i3c ones
> when support for that is added.

Agreed. I'll decode the relevant error bits in ERR_REG and
provide more specific error messages in v2.

> > +static int bmi423_i2c_probe(struct i2c_client *i2c)
> > +{
> > + struct device *dev =3D &i2c->dev;
> > + struct bmi423_i2c_priv *priv;
> > + struct regmap *regmap;
> > +
>
> Given you are using some what unusual i2c calls, would be good to have
> a sanity check on them being available. There are lots of examples in tre=
e
> of how to query supported i2c features.

I'll add a check for I2C_FUNC_I2C and I2C_FUNC_SMBUS_WRITE_I2C_BLOCK
in bmi423_i2c_probe().

Best regards,
Zhang Zichun

=E2=80=94=E2=80=94=E2=80=94

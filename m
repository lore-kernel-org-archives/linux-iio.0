Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737776;
	b=H9UExPy2yQo5TiENv366ArHzNyAvpzBCwylq4bpugj6owmSG5yDpuDL/SfQrhjyS/dCs
	 CC1cA9mKBo1eUXOM7LztwXiyCo+IvGIKmgUVH7RHdOc7clG54h/YpPOSImE5hHK6QfiBn
	 Zdow2/u8tUxs2RaOj1+ubZvduxSMPOQ29uCJQh6FzuLAGQ79k+tXchWQWivNRoVlKtIG1
	 pNa/XShxZjn9sphfLiqyav4yRz9l3V0szjUDTdD8VUW4CSuUTIXkXol4nAGFXo3T/mEwi
	 Eu15SrhyBvMCtKOsI/Yy2JDqnB6ge6ks4L8ZHAjGpdNcmRyem/RYJNw2KTdN/cAE2mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=YUHyqvb/Ypzgfd2cmoG6IITI+kcY/9x5of2Nr0of9TQ=;
	b=BCWHdRhHcyAfcxqHZHXXedg5JcoyWIwD3wfFo1PuTnF46K6iOYYtaE+5oIE9+T7W3SiR
	 qUYbKpZCYjTk5z6TqskvTc+a2RJfffEcCz8VR8Q7PJZEDt/BMWrKIIYmFT27lzwujo99G
	 MxJ13hFZXZ100+KqEKjox7D3kQFQ8ruAYUqt9Vw04wPUP5eKQBoEBaP4Vj2fmBuoyc/SM
	 gQgQDSnJCrJSpmngF3jNQCccSiclpUnCjR8CcCHKHlf7wz3D6COjISQGKSiB2NyQ8X7V1
	 jPuLk2u8KKwb/nr8xsz2NWLCvbCeUsv7826hFXcydRMgS7dWdquxpBS/DSeEjOFIG6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I/1xlV+Z";
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98758606A33E
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 13:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98758606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/1xlV+Z
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so739205a91.1
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 05:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737775; x=1797342575; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YUHyqvb/Ypzgfd2cmoG6IITI+kcY/9x5of2Nr0of9TQ=;
        b=I/1xlV+ZhJX8JG9jLE/tZuJ8S5WpEL8ZyRFGRoxidyora3tPQ7htU9kJ9Wuy435zhp
         GF0gN+18I85cC3KNa8tcUGEjc6eBw1iRk4kkLS/iQHRtuaC1/kvVD1KOneXCsn6mpH9U
         OrVdxMwhbCCazaOJmi0MfdrdbjoDZ+mZGkWMuvGfCXHRFYlfTLcLeSK7KEWb48PuQtr5
         7fjF+evZEmOZ6pQenVKlKItLtUvsoNMxUt3aNeCw4FikvCuCj+1s8jKDxeV5xZa9pgPl
         hHbd603OGI2Hl8JZQgt7bkAaQMvJBANF00ND5aCrRb+nB2JP/BDWZ79GIB80ObvKTxW3
         TB/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737775; x=1797342575;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUHyqvb/Ypzgfd2cmoG6IITI+kcY/9x5of2Nr0of9TQ=;
        b=mQszLMPFjl64uAdpjQ7pDNdjFTAU58f3hy6fFIkmTXMe1tvzfCmRigzwMTLDem1LEU
         /x8Leuie0gAIZVjZSqysqTvKT4ieYRL/W+cpsVov0McVxgcezdbdkhKG/NVJbOz9M/Ts
         baH/169jufnmvzxjt1RkSWemiyNcC4MoSRjNfTPO9tj9pueDtRuibdVATxW27HRPVEqY
         zTMx+tudfZZj6KOmBd9S2mn073ADSU6htdUeul9axsNa5D0o3ZEAtEJNitJK0GhWppHQ
         FEJTjY667eNxdvXWgUCJDCgVGRYV3NApH9Z5g0wm00AIK1ctv1sZr6gehy3p2nMDgJ49
         S1DQ==
X-Forwarded-Encrypted: i=1; AL+hErH0m8njZqmeojtKCHdFq/uBfR7ZIiWjaMA3E3sZy4e3vUXIzP1yDtUq0VnoBPPwNuUIUfVDaxAyS5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKtrA1m28qTWZVny4Z+Fz2MVdE5oqT2vavyB7LD88XdlCZ3lRJ
	KxnwPaXRu3qveSS4rcW+HcXITLtFJNnGQK5kfm4AEP/zt7V4PjT+6/1W
X-Gm-Gg: AZFdTZcJZt0LKwlZxrBRq0OMiqlicFgOWOT84B48We7VuTfhyIhG+2mchNnTdmffWuB
	SvSE4B50mK9us4XykaDJ3F7MbQuDNdzuCWkYi95tHZVzqMxO9D1k1U0/JiIHG+s0xhvGIkDRDM9
	BZQW2urmAnYQq2rkoMBs6bXPDhEUsXqnriY+EP9kldcI06RnQ5z7HiDNQr3H+WXUCCg4Qxw7+L5
	5NPnMG1r4/gExzO9ypo1Eq0NG9HPCKTvclWqt5+PVQcNYvT63qUT5zt3UYQmH3GMr7wFuy0jt+5
	eXB8wCWbgoQ5aJwj+ryW/IouMJ4CkEcbeOIwqOCSYPyFKtuf/Z+JQG81aAqToCZvoziBJ6euWLs
	SvJEvY00mzKjLpuQfbKGWW8+5w8B5rEWwbba4JYdAVYPK9sThtKDIHMYsqB51+EPGMM+R6y6A06
	v87Rz187qrJGoGpzg2RtGPloMO2Pfuy3fHnvsf5OYsOVtmKugY2hBLq0Ynm5NSydejoL3JQRLFl
	zPJ3idG2Q+d9eGo5lEvb+HsRUTx9xjm2X+wI0DEqsOjwbw3wbaUawSLFXwrQRzyfm/kJbEWyPRi
	52/eBgB/EgHLUwG2TsDey1Wzmq+WyCXJn6MoEpfsJqiUUWbxyFR+TRAMzohT
X-Received: by 2002:a17:90a:d884:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b5e0653e1bmr11203265a91.35.1796737774899;
        Tue, 08 Dec 2026 05:49:34 -0800 (PST)
Received: from smtpclient.apple ([2400:a7c0:8000:b:38dc:ebf8:e502:a68e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm4533646a91.6.2026.12.08.05.49.31
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:49:34 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] iio: accel: stk8ba50: support mount matrix
From: Siratul Islam <sirat.kernel@gmail.com>
In-Reply-To: <axfCttxe1PJyTLWr@ashevche-desk.local>
Date: Tue, 8 Dec 2026 19:49:17 +0600
Cc: hexin@hexin.host,
 linux-iio@vger.kernel.org,
 Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <454BB14D-6331-47E9-AFBB-AA3F6982A02D@gmail.com>
References: <20261208-stk8ba50-mm-v1-1-ef47302f3c0c@hexin.host>
 <axfCttxe1PJyTLWr@ashevche-desk.local>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 8, 2026, at 2:41=E2=80=AFPM, Andy Shevchenko =
<andriy.shevchenko@intel.com> wrote:
>=20
> On Tue, Dec 08, 2026 at 10:42:19AM +0800, He Xin via B4 Relay wrote:
>>=20
>> The driver ignores the mount matrix described by the firmware, so the
>> orientation reported to userspace is wrong whenever the sensor is not
>> mounted axis-aligned with the display.
>>=20
>> Read the matrix once the private data is allocated: try the ACPI ROTM
>> method first, fall back to the "mount-matrix" property (devicetree, =
or
>> _DSD on ACPI platforms), and expose the result through
>> IIO_MOUNT_MATRIX().
>>=20
>> This one is sent on its own because the firmware it is needed for is
>> unusual: it describes the orientation in _DSD "mount-matrix" rather =
than
>> implementing a ROTM method, and those tables are part of the board
>> firmware, so they cannot be corrected on units that already shipped.
>> The hardware is a Phytium D3000M tablet shipped in volume, with an
>> STK8BA53 accelerometer behind the STK8BA50 ACPI ID; it is the only
>> sensor on that platform that exposes the property.  Newer firmware =
will
>> carry a ROTM method, which the driver then uses without another =
change.
>=20
>> The other accelerometer drivers that ignore the property are not part =
of
>> this change; they can follow once the generic handling in the IIO =
core
>> is settled.
>>=20
>> Tested on that tablet, sensor mounted rotated 180 degrees about X:
>> without the patch in_accel_mount_matrix is absent, so =
iio-sensor-proxy
>> falls back to a udev/hwdb override; with it the matrix from _DSD is
>> reported and the orientation is correct.
>=20
> These two paragraphs may go to the comment block after '---' line =
below.
> Otherwise LGTM,
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
>=20
> ...
>=20
>> + if (!iio_read_acpi_mount_matrix(&client->dev, &data->orientation, =
"ROTM")) {
>> + ret =3D iio_read_mount_matrix(&client->dev, &data->orientation);
>> + if (ret)
>> + return ret;
>> + }
>=20
> If you need a new version, you can simplify this by
>=20
> struct device *dev =3D &client->dev;
> ...
> if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
> ret =3D iio_read_mount_matrix(dev, &data->orientation);
> if (ret)
> return ret;
> }
>=20
> In this case it will satisfy 80 character limit per line.
This caught my eyes too but noticed that &client->dev; is referenced =
many times following,
mostly dev_err, and if we are touching dev_errs anyway, we can convert =
them to dev_err_probe too.
So maybe another patch?
>=20
> ...
>=20
> On top of that, we may introduce a helper that does these two at once.
>=20
> --=20
> With Best Regards,
> Andy Shevchenko
>=20
>=20
>=20


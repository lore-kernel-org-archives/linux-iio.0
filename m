Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463723;
	b=kMD29oHBxfUII1J6Zlic2hdDTixnR0GxR1jyVnSdToOufdG69eJK+OyTrS/vDsYWkqeg
	 Tw4OKmiVa9TIopZx5NFwXjK7E9A5dZVzbL0sdpYeKEBnBWB7fuvAng63wND4cWqqCg9rS
	 HBg3pC5Ql2RxMHu6F8mxz/Jxia99PFwWyoZ5b0cmnWnKhYfijCJs4YzE2xCz8ws3XuXtY
	 Ql/q03XeoBB7u4PyIAj3WkwL8R6qeNqqSNfbaxbXkwE019s7d73u6QYF5m0mfFftreyHu
	 xuhY4+BhvZPUM7ZH30XBPR1OQe4hHiOyxqO23EhnbJoRgxqdxl4t+zd/Y+aRzttwPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KSeGWcK0k0dZLna+R6T/Z23TcS9TZHRtOwJOXSVIMaA=;
	b=EgjLlKxjsYQwlLmxvB144WtBuOxKmoOc1XWMxOIv+tBZtKCVXn5RtM2LIShSnkenouCM
	 gGFL3h7u5i2y0FbHIeyhGEz9WWRMSz3AliVjIhf4X2eIteDWbnlpSp3n8lw4HkgtOlE3a
	 PP9hX0wazTODvLvDK1QIyE1ksFKQRQk4K57HiXSGk0Idh+MFgkLF2lDGsqubqRJTygj84
	 K9TkZZUp/H18T3FKNXV78VslHcvWehfSXJxWfDEHiRUMncrd1yT+O2lYpDbRsjGEtU+7B
	 g5G6OTj3QXrE9uLkw6d48perQuK5C2OEpmrnkzt700EVjiM/YHtBxrX14Pbb++7sHUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A0yoMfdy;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0570606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 09:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0570606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A0yoMfdy
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso15590575e9.1
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 01:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796463721; x=1797068521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KSeGWcK0k0dZLna+R6T/Z23TcS9TZHRtOwJOXSVIMaA=;
        b=A0yoMfdyxLXcdnlWGPl39pJ0PrFAdkp25oHiPaKp7zWyd853W0p8Y0ammFXBTo3uPN
         RLxAkkjfwdUJhT5Q50XXDpjEmMKyz8tao9iIw3/kcSkTABhQwUbVzEAB8Frck3Tq3X80
         utO5TJ/5eM5MoYVAyOCDL/ZWMax7hb1C9QfMaGa2HZaOeJDNWUigdnoBL1dJurvOAiSR
         0+/1gbJjddhwkDi0OQ3pRuLrh27rGayp6bcs3NMWFD+RsHgBaXLwEe0bwIcKK6r5qPYm
         6xo/30o+8tqs/uyKTRvp4dTPk1IRWEHeBuCDVHgHYuI6iITE/jOZJYs2ciOIxtC1obzv
         YoTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463721; x=1797068521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSeGWcK0k0dZLna+R6T/Z23TcS9TZHRtOwJOXSVIMaA=;
        b=HozJ3Sug+pa6/NVu8IZ5Nn8MHifdScvZmtZIWOvRNktRqNlEDsrrPu5Fo4mWwIwYrx
         f+rZ5R+YQw6BsKBp+IxvPBYAVDhsi+0UNrzubtCB+5UoshOrBS4CYkik7eziKHrmTFvL
         V3SB1BSZYzIP7zDNc1Gj/nQXQLDsaXpdlg6rZxNIrdmGTTp6jJlOWQgBv8o1n7CdssQs
         lpa4e8HwS98IafBLEUzatyTBUNN1Hi4v+l/z19kXO24+2XUc6BRFjWvfGk8qcpNhVeBI
         XnA/jsZBUmob3NxA7WlGWZDTYDkT5z1vozsONE6nux/x+66RpoeTSFn0kjBD+il/toSa
         o8jw==
X-Forwarded-Encrypted: i=1; AL+hErG2VlbmbvQ7abaUkDZX2yQMMZffv106B2qqGzrlqTXqOJ5b/De0/4Ox50NvGP3qU5PqKEXdWvMU3qs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jHDHdDm5bX6jjW3NieI9WFC9EpJnk4zn25YzNMhp8bf6cbHld
	SguVidvFgZfp6bthn/LlI+PGNj7ESnGUd0r+ibhFAz93x6fyQHPeoiBSmh4V9YzmDHQ=
X-Gm-Gg: AZFdTZf/0B0Z790Awl8Ex0qL0mICMv0os/dd5RrmFxj4k/IDlOe3WfAQeE8U0JTp99K
	HyRO4ZVewLrHmhTyi3EoWXyHF9qtTo5xR5KliVEOnca9czi1HBqvh6sID7flou+VjttBklTs/ip
	28TjdOzBxBTwUH4LyCKmWpsRrsktOWl7kyIJK2h3mdbrAqo4x0PFXJVp//WuijevsHqWPSQgkG5
	R9P3ZihZyxzoCkN+kGi3+xRBD1GQfRWHq2IwIQR4mG9yZ/RRoMyUVMznpr4RisvTYq5eCDTnYPR
	dhwLUAC8RTataUiO9Uk520L51Eoq1CF/VPvHZggxGyH6vCjdSawj+h/KocGD3WxHUNm/VNE1M54
	0oDeBrCkneotdbtnkUTkEGbRX9TzVaM+AuDZh6Laf5eNH7/zQXs9veySIDltIeoPEctMAUg8eVw
	uwsKpdBdnQYKHb54fyR28desNaaO7n2BiwnmbOUyfaUmjXWYS0CmpOlMnecv/rLLlWp1VyODcVL
	IT5+x+BOe/cA/TwmPOzmEvnguyaLoExS18d3FIlP612IQHGNbhsaPqRbNM5QAz0lHkCk67wYS7W
	jvEpzgaApuS8vpw+rxAA7fDR1S5s7ZAJ
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr85942775e9.16.1796463721328;
        Sat, 05 Dec 2026 01:42:01 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm26755905e9.4.2026.12.05.01.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:42:00 -0800 (PST)
Date: Sat, 5 Dec 2026 10:41:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: NanamiKite <nanami@yosoro.hk>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Message-ID: <axPbj0CCDLDbnZ5Z@monoceros>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_9200994207A2F601959504D19340EC540707@qq.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="fjs6tejx4dihn2g6"
Content-Disposition: inline
In-Reply-To: <tencent_9200994207A2F601959504D19340EC540707@qq.com>


--fjs6tejx4dihn2g6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 04:55:04PM +0800, NanamiKite wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id, so there
is no need to include <linux/mod_devicetable.h> (which pulls in a lot
more *_device_id and thus introduces many unneeded build dependencies).

I'm working on removing <linux/mod_devicetable.h>, so it also helps me
if you don't add another user.

> +static const struct i2c_device_id qmi8658_id[] = {
> +	{ "qmi8658c" },

Please use a named initializer, i.e.

	{ .name = "qmi8658c" },

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, qmi8658_id);

Best regards
Uwe

--fjs6tejx4dihn2g6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsT3EEACgkQj4D7WH0S
/k4/ngf/dilSQTYbKjksuA7XkgqDpDoITPdch0CSJbt4rLVqAUXW+kq+00oq13hk
4JUXB+fZqbgI0jcClhC0aXTMYoK26+nLEsJa5PwwWlERbuel4vHajcUhzfUEfjKh
LBZP1m7EIMEro9E3R3+w0YjkqjtKdSNOdeEtXLg7DMfxIFdoVdJsWDpbfPplEaeL
YnDQsu5KzCFbZCeMvyx9IvKppNy62mS+Ub2rfRdh+OcRINfrRz/jlOszhbxghKlM
925yskXmJ7RTZVPiP8rZe0UALnTIYua8oF0p7ff+MKoXDUAH+o9R6sHKnoUGQeJQ
YfzBmpNtwiJagQmSOpzgt9J878wOxA==
=pRju
-----END PGP SIGNATURE-----

--fjs6tejx4dihn2g6--

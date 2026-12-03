Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309122;
	b=WMyxXQueB9QeUInaZm/qiBSV4vrYCDWAe+QuxDWBDc3aDFonzTmXN1cjDHeQaioxh9Va
	 RmTenLiu4xyqUIXxbeQLFr0QVWkDrpMcgZMSRKCEMGYo1IYQwB9qM+y4QQ+fH4KxBCaD0
	 C8i6aiJaxGHM55URN/ooBsP2CBEDrk/evTWaFhEhcHOXeb2UOIC8kdaYOIIibAzD8bxAx
	 SEeTv+8UkF0Lg8+ZaAvCypJqvUnv68eBCvlIgV0k2SnydN7+sjvkTkrui8d76TWZ6znx+
	 YytneV6l93VwRzEm0PSs4yfdJgE2UzExNTwjrLBhqMRHlie9n+X2s4CJURW7KPe+/bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tu0Lw0Lf8/nAq2u5bwxwGN38kvhkR3lgBm3VJmeUA1M=;
	b=m6EdSrcitA3LDW60SfrFEEElF7AUlSUhLH0+8kvwQMJz/xqYIzkPOydlSThUlh+26pQX
	 CFfCuPz85ReTDM2oxc/RY+as+RK5mCVqpd6bbjR/SLSj/SCqzICMF/3g6iEzj/SCdH97y
	 r9erMQ1rRXInYv21ui18WDJLX/E094UvY7ae82HrHSCbZKrRSVsjlskiBAbuaOjMQt09C
	 Sdfi1xkDOqp5p6OWAvwZ1eZEYPLydxVAaMv/4x7bF8cLDNxbdh43XIB+6TzOgzpUVuWzB
	 giC78TD0hYIEjbPJIhdlSC2i6gkmxN9pFH4ZKMlnT1ztjqbe0h4Ay9CHvlSn0koIzCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQ9bBh5+;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B21A606A32D
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 14:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B21A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQ9bBh5+
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5786e099cso14961831c88.0
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 06:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309121; x=1796913921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tu0Lw0Lf8/nAq2u5bwxwGN38kvhkR3lgBm3VJmeUA1M=;
        b=NQ9bBh5+AJR6jjhRFPCUSG+YnGzN2xoqGm0TY7qTdcdUG8BfUS5e7uefqHh+/bCb8l
         0YxxRVKacAhW5YpMndC3Mfat4C7RPI7u2e1RFyJLrdYTc7MocaUX1of7IGliUVfsFSmS
         z0JfK1VQRHQKS/VQiJxUAALt5l/cfThQ6e9gKgWVnewGdDM33pAXFkdXRbn5kg+GJDd6
         zRix38mMu0fNTw7zqZLyeXLkabV2V8o+IMMelbZrvTgOt4C+VhvHJX3ic3X2bsGDHS5r
         hdVF2q5jA3KIaTihLDxqEOg0/UXeJNebLDw7OlcOUR1Ov1k0uVmBNtavOXkQ4hQiqOb3
         MZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309121; x=1796913921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tu0Lw0Lf8/nAq2u5bwxwGN38kvhkR3lgBm3VJmeUA1M=;
        b=pYPBJW3xF6hi9q7qlv3tHGNvkz/mKCjanuJcoFrCpMPt/c/UFft2Sq4Sxm/40ZU8FS
         5MijVfwDJqYroCrlnMEbOCcrgYvtgmHw3qEsPwjpOw14JU0UmLvcG7sbbkyESdU3Q5MF
         fBXA7B8QYBiOiZ0QH4kayEw21Wukd0U7N1FSVOCqk1JviBDye1vmCL6YNb0a/NnRA/ih
         hIHMJsNjaoWBAR/xwBTgWi8MJITsGStV7SqeoQDXpqRkpvxZUGQzHkJp+85PnDiPmDhj
         UyoYWVSTV6q/wFeHg/pp8EUbrIfM+3s2Bjj61phENyMxOiiumVvPRU22CRH0UTV1ereU
         7aCw==
X-Forwarded-Encrypted: i=1; AL+hErFcI9+otdhIoJoCV90/f1KLwurvRh0wGtdKrSXzT3iJo8X6ZOTEI5AHEqUBvzZaxuMPVEYYwEjYueY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XXG6GBh6rBLwRp7rAWlfb+MLhK8h5vh7Mkzb/aNmT34UlUQqf
	viCFjL5/01YwIQyoc2VoX1C9GPjYeI4P2a6OcSRHQtUPyhz2UvAJl3NV
X-Gm-Gg: AZFdTZdiBvweKF0vKy/qPEtmm2roPCdqtVWWIbQs+G3T4iosTCy9jSZjemtdLOm+28c
	3WLbkkDrWVWSxXMy6GEqsEcjudbQxWjvNvi4WrzFAJu/X1SYO9S7LyXFhfu6vgvhYJ2nYVeGSZQ
	XTkPxRJ4J7jxbqIlYIkVTKbIp1IPK6W6DAJ5qJFFINkgf9yW0BddSKGx+OH1rgB0qbr/e/T5FZ+
	PogV3SNpDUYDILL8gbmGkgrIS7ZmJg/49BsA54oH/lSb8WgaEgWn9ORgo+LUOMUeQHUsAJMAcRH
	e31yt6sviRpzGo5jDTsgGQQa/CDdjyFAic64Vio/199rN37DbCI4s/Q7h+pqgP1RIkpVR9r8zrh
	tlCwsr+Out5nJI9XTK2GwSpRypBR34TR+BcSytliGAPtfR0avK8Er3adAv2s44pIbf7rmDQ1Gxi
	2w7+E20tVz6FbtZV/lKMvqOKTdQiRerHdVCzBe97F/oJh2iM0TsXG4VZXLbt3bVRuCXBJ5ahipr
	X3+wHKxFVc/tXmSMrK6iEV0W9M2siSgA9MQVy1/dj8G5Kslb1CnxyN7BwkLxzZq6Z0tAdWSCkNa
	IpjTHFcRT5c1xBvAFLdnjR3lhcu4BDl2iyBXUsL50vCLtIf+w0WuF1QG37WzFUqOyPbKR29331Z
	49IeggBNrYWA83FqogM72tIlk2Dlb6yrwzKkqJAc5mIzosplWhwiMFwZYXucJd4g9EkefcUtgFl
	s4xb4b4Jue2bqpA1Q7HPo30Ayl5cdsHMYn+/BU41Lq4qy+J0X6jKhY9w97zsutR3Q=
X-Received: by 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b55ff0e104mr38438796c88.31.1796309120691;
        Thu, 03 Dec 2026 06:45:20 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm102516734c88.12.2026.12.03.06.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:45:20 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jochen Henneberg <jh@henneberg-systemdesign.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bno555: Fix reset pin operation
Date: Thu,  3 Dec 2026 20:15:14 +0530
Message-ID: <20261203144514.339480-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203104944.17606-1-jh@henneberg-systemdesign.com>
References: <20261203104944.17606-1-jh@henneberg-systemdesign.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 11:49:43AM +0100, Jochen Henneberg wrote:
> The reset input is low-active and this is how the dt bindinds example
> configures it. However, the driver code treats it as high-active
> because the gpio functions set the logical state not the physical
> state.

The change itself looks right to me: with GPIO_ACTIVE_LOW as in the
binding, probe currently ends up holding the chip in reset. A few
comments on the patch:

- Subject: s/bno555/bno055/. Also s/bindinds/bindings/ above.

- This needs a Fixes: tag, I think:

  Fixes: 4aefe1c2bd0c ("iio: imu: add Bosch Sensortec BNO055 core driver")

- Any DT that worked around the old behaviour by describing the line
  as GPIO_ACTIVE_HIGH will stop working after this. There is no such
  user in-tree (the only in-tree bno055 node, omap3-gta04a5.dts, has
  no reset-gpios), but please say that in the commit message so it is
  clear the behaviour change was considered.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007216;
	b=5RAh1dEtrXlIGZHaqrkxADDGhfBIv7ledQFkXyL7CaAfGCoCQb432sMJrC9fS6ra879U
	 KhxMms6Q0Ujza0YmZH7rJBtqal0j0Uhtv/S1bygbsH/TkOSuRoAoLIcz9N/gnk+I3Rc+7
	 0a1+ON3utSxTGBlPEbyF9YTRaLs4ZTX9KJabkAnfXkvwHm8LLLUyw3RWF+Q/VNvwDaSb8
	 lfSJSk5UU8jFzYKWn72/UUlhaIkfFnD7sZlIkUWCLTPyhvv3V30MwBd6mKTEthiCBlGUn
	 s7ogm9P/It/o02y+LTijaY84seHcp6YlMoHfdaYuSMey/oSI3uW690Z1n7XwNJzeH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+FPhu/Lu3pt71wOoVAA76MmYqD7g74Sdr62hqycxPn8=;
	b=woedzwCDpol/GnXd9TNhG4UUy5OmlhZGu/v6VLA+cZOxxpdIRHCNyhEEopFC5ykR0jbq
	 l6+kdUwfvQtdPtlaCmLXNgrHwvJboxwA0nxYx6U1w1DdcEmiRTbpAx+llSE85TdffrI8W
	 v64rpwfY0VgS1G2mM+5GQHMnXW7ite98DK5ax7OQ4g8Gj9M7FBAutg/lJGbCDMakLvpeV
	 sQG3kSL1vdWy93Ezre+V8l4aEcIn+LQtyY7tFDBy6NISRAVkW+18wULrPfuSgoI5yCMEc
	 92v2SfL5zGUanDvq9wSUaXpdj65eDAWKyjMwiHfMDOyF+vr5TcJxyzdIRgJNJbOKPiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UL2wMZob;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114DD606A330
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 02:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114DD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UL2wMZob
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c336eab8so6950314eec.0
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 18:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796007215; x=1796612015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+FPhu/Lu3pt71wOoVAA76MmYqD7g74Sdr62hqycxPn8=;
        b=UL2wMZobtGih5zgpZMCmmRBP5u2xdTH1QYLoKoDU3wrnO/unMgJv8fHM+w+vEYSfeG
         6MheZdvKmfVBfD6uRFYtv6OE3N2wTkZD5CmkfSHkcYNJAtw2fV6oupdG6VYLxo6nq5jn
         YTF1yLNmfABag5sbr9JgKu0ODW3K43DLiHjSgafVJ1DiCyO9zsZwRW0kyYZGrrZ/TlKr
         CoV0H5rSNM4HpWUHhVBIsTA1ee1Phb+EoRsuK+AkRWDn73lzYb+jEKzU8i6GTnlJ6XZm
         R6Bp8++p8yRp+0aPGAZyC/x1E8RDrjR7/Eu2CnfKqsm0f5/HX4WjJ6s3TwQnHdZnN1oy
         gzWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007215; x=1796612015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+FPhu/Lu3pt71wOoVAA76MmYqD7g74Sdr62hqycxPn8=;
        b=1XYv0zAC5/S4Htq6sTBWZOqUyGnA3lE6MgDY4gFL09i4T4s3uM1lqquKVzqZiL6E09
         7WWT7hLJHTvJJEJAfRl/8Oo+I9MaLiMo9jfXvwKh1CfDmywlOrqWCGr8NeQvKL4OU9aw
         6DSPcUchSXjVdiHVEV578rAM4PZSAogPkCOzynoepz8Z03o5AlsyPAO7vrmrHDoTdjSx
         3DM7do12mN8v/DimoQw8CE+0RfK5XrdWUnPd7XY/DBSz6FsadxAG9/f72Z3TWTDXo2Lw
         qghwWpY9Yu+ccYEyRndWOOas1NhoDxAVVlcupNibX2Q8eTHddvZkai/olllQZ0fKIPTE
         GNAw==
X-Forwarded-Encrypted: i=1; AL+hErEfYMSKVc8FekdHk2HoDtjcPNmWpPx2ZEeTGnmpL6mW69j3KKx20R3Z08ShloGucJg4HG1BjHqOryw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/iAFKCyCcLMoUDJZaHxtHGslBNOvawW+1m6qfYXWOuDHFZXOP
	dCzIRB0blV09mMZZAl1E7ofrHFuZ1cfv1dfNX/hiJiX+5GY8DgwIlI3x/dz52d+Kd/g=
X-Gm-Gg: AZFdTZektn3NE8JpPWmiBkByrkC1M4YiXUdsY3zp/imHiP6SJFbBOBCdcX0rIjEi4bH
	8lqV8c9KWOGJA+n+0Z5lNOQMuW6jeDvwj5s2L/2uwoYRoZH93AwSr92h6BmggehuQP4zt+qs1uk
	tlzH8DMqLr2HhGkQPUAwvswZKvTqgoLKizcLwq33ghv1KxpNJwyfTzX6A51i21WvrzQoaRaA9Rn
	CB8K8FOyqRS/RPfGZAGxBszQL7tXKcvRetlqt0iVN2bFB+XUmHIkB1QZdAM+8bC7A53pTgRCV53
	IKN4ENamO+gqI34h6EJT7A+tFEV6tIu0jpKltm/aA0bBk6twk/CNufIIylhi5dJEVVNtkXX371v
	UG2tlyVO1reDg/HDA7/zDpEp2Pq6dkZxaTsPHHt4acvNxOJzfnqoI9eRNvnfcB+Wlx1ZcAcCpud
	gykmBkEMdwOZS4aVo6LcSrKMR8x5CqE2HeFGFsLzzre8Oc7asVAXSb81uSgo1ZgxQNwxo82/jWC
	poZj4XsfKdpgyMtN/RKzr+wb9UhVz/uuz45YiCsZ7Jt1FEPyGyrgIW2fymKYOCRgnKJVpIBkEQV
	BobX5PNrXVq3GBA2bfj/BgeDiFWhRAt9OGf7BOf5cIgxeZE6e5uvSbPI21ozym6QfVnf7WRmrEi
	h/9Usyrcq+8SgT1aH4/L2zpQHawFzp/pv1i9wu5ncuZnSHU09MCLyqjaUAi+6vMrRbU0IU6Yu5V
	IIn7qeMJh1/SGDhuokAbSd6hGqJ0rkUOcsypUoo/FNkg==
X-Received: by 2002:a05:701b:4503:10b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1b5524d74aamr30413771c88.14.1796007214865;
        Sun, 29 Nov 2026 18:53:34 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm74084924c88.12.2026.11.29.18.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:53:34 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: rva333@protonmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Daniel Baluta <daniel.baluta@intel.com>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bmi160: fix SPI initialization and reset sequence
Date: Mon, 30 Nov 2026 08:23:28 +0530
Message-ID: <20261130025328.19888-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129-6768-bmi160-v1-1-0182ea92e91d@protonmail.com>
References: <20261129-6768-bmi160-v1-1-0182ea92e91d@protonmail.com>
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

On Sun, Nov 29, 2026 at 10:24:00PM +0200, Roman Vivchar via B4 Relay wrote:
> On power-up, the BMI160 requires up to 10 ms for power-on reset to
> complete and defaults to I2C mode in suspend state.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>

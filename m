Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500038;
	b=SX46jDyVbNi6WQuw0LBuf0RXZIZILJunT3RVSAU0vQvCA6fQz0lEoO+uZMM79Z7SGKlK
	 gUd3dCtpHLL1DqUjr6VM8wILzCiz48Yci5j50SO1v0nsLvSB6ZhhZ8PoQEHsfgcJ05yj5
	 5/0DI4pmjPv5D+KF5/P68SSorcMcvAjwgcARtNPxug4ENRS2HNp0X9L9PX75PmovFHDfZ
	 u4GHfwMsUV/qvdCLsgcK+r98bG3OMV7TFuH7vste6+zWqQv7q8OcxwpRF0EBId8Zu21I5
	 6b2ErQE09dx1C9+bPaHkM1vUHtABjHKiTFy2xF6YC+7lBJ15QSk0PSJy+bR2fjew48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500038;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=uMGU7a8TvrDYBhB3EnS2blc/YTtihwNUyRbjZHI99Kw=;
	b=CopfUO8FfkHTwiIFQh981H+WrUTrpAMfVdlOUAoYLoo9/Kcr84I2BwPpuXsDK/0tafCS
	 QReh2wRjb8B+sDktCiL+4Tq0zh/4Dr6Ou3mylF+AWvdyDLzaFuge/XGvLxWXEWAZCB/fl
	 HJ7jdvLZoXFyFuivtqI5Qk039Ysjffj79ftPE2FY0nO/vtaKnJK2s5ybXIs8izrFAh1+l
	 4r06rMNlPK8LIaQdv5k0uekCvSXqlxUBRlvNI4/cxYpwj2mZwD6Hq/fvuqHh2Xv4140x/
	 ySZFJL5y7skZFLKsF6lxpNeZRtnW8YUowwrFy3rNSaxd6fi6CYDMx7uhdzERZjnFNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.129
Received: from mail-oo2-f1.google.com (mail-oo2-f1.google.com [74.125.231.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47A0606A684
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 23:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D47A0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f1.google.com with SMTP id 46e09a7af769-865f364f920so132796a34.0
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 15:20:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500037; x=1799104837;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uMGU7a8TvrDYBhB3EnS2blc/YTtihwNUyRbjZHI99Kw=;
        b=WktT5RfS6VtvIywjO60HjeRVGkVdWwFvHg8iJyBCaoVOtTnNiShllwXdcE0xM6zYUL
         bvAmWxqhhEpCZbZ/KIcDpSMW90bdfqazRmzpiD00KEfpdw7VlfdDmKO0XhNShor0K15B
         rWOKIUybc+ecvX1dKQkLmpkZJvMdHtTgEEUEuYYuiHK95Cke1WTE+cQZNE+MLwbVrZFL
         uTgFFOvipIy0BaKabNwHMUlqMPPw6ijoqBJwEJHBNJSbEN5lS+7ld4AimKuTmMVG1GjK
         IuzTNQ0yHEYeiLd4ZkCZ/kOq09+qJnksmfQViFfjhw4B11lXP08RVTmRTdFWvu0B0KB1
         BHkg==
X-Forwarded-Encrypted: i=1; AL+hErGxOCFVLAsL92Iyrlb22s9Tx71cdFDTJzMwTcFmslqKSNstESq83W1fUA3WyTdjMasbHWA7q4DZSNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTTyf8lO6tnbd3+AV0GMGmo4zlEstyXd6dqDh/VEVv12XPfZKg
	+nP/3IMPWRCZHKnOzijSkfO6xs3/fyw0nFzACyGOobuuYsqiVDiW7Syf
X-Gm-Gg: AZFdTZfDwT8nV8e39Ll20WSUKbxjcEDoGfGC085G7ZKIOErWtd8xkZKQALEquUtaisr
	wRk3U60yKB1OfOVtxg7iaTr6o/9oYdI7RX0mOjNjKt2OdPMQ+iFFpdxXQh34/lgWBuENInr0zQo
	IiAonaUxy+fuUbxUiDm6VTD4LhfRUtZK2cj04/toxam1cPypSiff29W96KhA1tAM6zz+b/BN7h9
	FrbLGZXiyAz4G7Bs77FmCooX2APrw/DQ4BWmZbrnwcdxkaA/PeJIKXbV7+ZMR8VP/dnlDg/tzSu
	omplOKyHexXF45ZJDtohMZoH0HdPQRgYR/T38yabQ87BN+CUXc1t1aLGeF1JTGKW0GNSx9L+0A3
	LvsNt6bsMtQPjQQmz2W9cAmrjK2dEccgHcUwfA9Klvwvv5yvg2YRZ6BNN0cOip2In9iDerYnxwv
	Vxv+/WMtby4COAYcoRNzF5ZT0iLbgyaS24Q78aK33m/3Sfm9iUWWg2B7Bf0qO3C8WqEdYkgSAmT
	ath1GD4eUNkopPXqkd22tO0ri6S7k74uuAXIlU9OODW5j/c4j0RORKjhjUeaHdQjneo55JJitnm
	EYY/0WD0wCyHd9Ty+DhA4v00BI4cG2fYCXQM7mi2A7IDOWs=
X-Received: by 2002:a05:6830:719f:b0:864:52e0:cca0 with SMTP id 46e09a7af769-86683ee78c1mr20053033a34.4.1798500036857;
        Mon, 28 Dec 2026 15:20:36 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:a9d5:6cfa:ed53:5a0a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm25121639a34.18.2026.12.28.15.20.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:20:36 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: rpr0521: Drop runtime PM reference on enable failure
Date: Mon, 28 Dec 2026 17:20:18 -0600
Message-ID: <20261228232018.3831442-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228175233.0ecd8d2f@jic23-hlaptop>
References: <20261228175233.0ecd8d2f@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 28 Dec 2026 17:52:33 +0000, Jonathan Cameron wrote:
> Anyhow I want more eyes (including yours!) on that feedback before I merge
> this. Please take a look

I checked it against the code. The report is right, and I agree with
your reading: if the ALS enable works and the PXS enable fails, ALS
is turned on again at each resume until the next ALS read or buffer
disable. The device still suspends and powers both channels off, so
it only costs some power.

I think the patch is fine as it is. If you prefer the rollback, I can
send a v2 with it.

Weidong

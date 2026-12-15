Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339863;
	b=ZHQdPV4Z16eXMLB5q6jDG8feIhMVwdA53wpjyadlEk9fxBRcqgS6f8b4gzgtaok8XFep
	 BkqdLzTiX7fc9LdN/J/3/qwvNJK/t6k26qKrnz/kD0ake0hOHK2id8/XxshpsaqtAxV4p
	 4JUn4i1CLimt9hz3IQ16Pdo83Yp4OBShYRVglyR/W1uqvFqcwb44CCm9O1sZukMhBj+oT
	 0NidYdQAPUsoOH6pJ5FFP/9PzeFRWP6ZyLBjj/ZMo2T04HSDPreg3j0ZZCWt1jzU/w2F8
	 RKvvBrKAUG4NYGNMb4ipRQ/joei2N9/FUf3/TpqddWX4wP465NSfAhc8lVYFsDxqW1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m5MNzfxYAe0ARc1G3+IPscUfIZBS6CsdkKTa9R+zEOk=;
	b=3zDmilJlKmBf7/P6RQRbbCLJvianrkheDitkOs9Ljnc3dHtOmJfTcG7j8HkIHJ3vDeRu
	 u7tTeStNWDDW9OYbOnLDpv1DTMdpYg4Ln0lBi38/5NgaQ4siJtG34+Fy/vWmgfJeb7B/1
	 9HX2Peu+htUErBnd8FwghU7Tk57gXN7acsFUoaHF8hpGDEHj0i5sxMVGRybGTSH9ZYOtc
	 ELxAkeGdxEddTzJQ6mqgAqrOTkUgdS4RYER6WkKt5EDct6SOrKPIcpJX+o/xkjUeB1bQ1
	 4yeG1oK2+SiZH8t812PhRgB5bwJsuPyaQ1ehhibr4wIi2Uj+sUBD2kN69BauD1HifzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik7y0+wF;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8C0606A336
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 13:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8C0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik7y0+wF
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so251420a12.2
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 05:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339862; x=1797944662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5MNzfxYAe0ARc1G3+IPscUfIZBS6CsdkKTa9R+zEOk=;
        b=ik7y0+wFMte289HjH7fW9xlDQoDfKFaaOVbnAdB3SbZFRb3Pnoc4jYOQL6NC/v1iuE
         YVmFyOOl00D25XYWXbbZeQp10BJ9ZOwaKLrMVBrL7qcCiSx9GgYteGjse17gaqvh1OAw
         YiQ1IqiQ4+CdoqHwX2JhxWwg0g93CDwsR9rZMIj69U00w08UWMs6/Zal8GcltmHd9F9e
         vcnqDyjdfrM8jcIqH+e/2ez+8ma3pYrxY3M85Utm4EnUX4FamsDFgTXs6GUUgDpa6Jv/
         2alLP88Kru66MOdQfAlUsm+ldn+OMUsY+LPzO0hWBIvkmbC/jut7F3iVvtgDcecGd2b1
         bQUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339862; x=1797944662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5MNzfxYAe0ARc1G3+IPscUfIZBS6CsdkKTa9R+zEOk=;
        b=yyPiT74QxSACauBbDaygVcHdzBYzW5dK64dl9hgbPwy2LKFFF5E313rbvRnLtQK3fT
         9XcmeCzvKS5iE4pFb/8vN1CEFh22RZz17FLqP0cth8CEtmQbROspP2QEXQAv1rBrdKSG
         OnA/ZlZNJcik67TOXzyt25shSaKX1BKSKdQSOtnZC8a/5Oi2AS2Brjikt78BPAmIPoiG
         yEG3VtBz/Kdi+U3yF5hA4nOgc13bO0IoqLF9nCE0EcP2lI7VhzkZM9P6IfTaTiyb8jsA
         CWYbmlvQzLWj6T20J9h7lP1tuxe8PXtFtFK4FRZfhCt1fhRB7Sasrl1JxJclS7xPghFV
         RXYQ==
X-Forwarded-Encrypted: i=1; AL+hErF+0bh5fK032PTrYZZJpky6S6pPmFlWECByQTpJzLHmszlklx9uHh9qpNjsX4bT/FuQAqN+0qv5nHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzt4nBrMhapuYtkMVShe4LAvQfDKGeK4sYud4bYKc96LYqTjVb
	y04VFmxS3wclzZwY+11cBX9sa61IdJXRXhlQDjhbg31HmPEUkUHuOJVt
X-Gm-Gg: AZFdTZfO0sS5FjmtwgUGIoRErWKzKxUdon/8xmjJP9LcKwQTP6Ulr8oyALqfh5siUo5
	KPWa/e2BGx+tNA1Nr2/8ClsWcPtHMxbBsTFT+AMTInN0zwr4L7iCEdsQox5n8Vwdh3Urcka/HpX
	9ZieAHp+xVtcuIYKegUBx6lkO8qjYr1Zwz8c5pFxRdszK3DTAOkH1Ym8xqN+7SRZLUiw59dWvcj
	hnqFyfGvzMViYIDGQMvLnRYJrGqzwee8qjH/lV1OAFk9WaxilFy/1604WejyxGPfvvqH62l42Pm
	2AA1HHdAyIgFT4cuOYIJwMdeFug2MFBqUHdyB2uh72bHVQNVUyuNulTPF4VljPpNZtS6tnHO5BT
	jawqESCmYfEeZpegG0CQlgBGPFl6yfI8BBVOAhuTa1X0A647FU2jQAo/POWIZVXRybN9+s8LkgG
	cekXJJhgpQ33tJgUT+hKj/yUYpnKRYLWYZ76jUwf37bhkD2zjSqDLfFUOcQLpAASism7c+CRIyK
	OvrTZN6eIJyuzhXdWjbIFwEs0cABE8le+wlraAAPicKz67+Jock6eisf0gz/WTc3g9nGSaX0vF4
	XXNaQmcSfF1elaWtBkYDdlGOj7gUMz4dJHSA+DSHslgAPpMSb5ierg72Z6rjkKuLWM91Iw==
X-Received: by 2002:a17:90b:5903:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b9313be383mr1994750a91.43.1797339861153;
        Tue, 15 Dec 2026 05:04:21 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm3931458a91.5.2026.12.15.05.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:04:20 -0800 (PST)
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	Dan Carpenter <error27@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ashmit Kumar <work.ashmitkumar@gmail.com>
Subject: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe SPI transfers
Date: Tue, 15 Dec 2026 13:03:44 +0000
Message-ID: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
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

This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
adt7316-spi.c and removes the remaining spi_write_then_read() call in
favor of a per-device DMA-safe buffer.

Changes in v3:
- Split the change into two logically isolated patches:
  1. Fix DMA-unsafe stack buffers in spi_write() using a per-device
     struct adt7316_spi_state with devm_kzalloc(), IIO_DMA_MINALIGN,
     and a per-device mutex (keeping Suggested-by: Andy Shevchenko on
     this patch).
  2. Replace the remaining spi_write_then_read() call with
     spi_sync_transfer() and explain why rx_buf is cacheline-aligned.
- Drop the unrelated #include <linux/interrupt.h> reordering.
- Add the missing blank line after st->spi = spi_dev in probe.

Ashmit Kumar (2):
  staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack buffers in SPI
    transfers
  staging: iio: addac: adt7316-spi: Replace spi_write_then_read() with
    spi_sync_transfer()

 drivers/staging/iio/addac/adt7316-spi.c | 87 ++++++++++++++++++-------
 1 file changed, 64 insertions(+), 23 deletions(-)

-- 
2.43.0


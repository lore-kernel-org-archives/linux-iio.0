Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455690;
	b=DlJ6rLyaQS4dhAplG7kaBQcCoroiwnPUb7m1BRe7BOiHNaMcAq1ToMbP/ehtQJ3jTtYc
	 25OX6dz+7QRb+a4dSo/zPNNbjBsA2PiLyQm1/9Oq4TA4XP1GO1KfAArLV6oscOttcwnYz
	 2ZK+3aBOXQv804jXC/es/IkySkD3stZBU/qp3IcvvFDUe+lwOGTTKMeWi1jNvjRT+Cdnz
	 zTglVOW6AmKqQNmi259QDTcjioMAAXmiC/gDv9dP0+No0JonEOlakEOjHWgpobpnanV68
	 A79vibBR/ujMRuS+uYWoe5oAHhllCV77jfslJ5ingv1eIuBr/1EFlk8J/UhRV37vdHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=61oMZ4gM+MXEJKRgVJ3CTPE18+KywuUuAcUWYpP6hOI=;
	b=I1AnWecVBZ6OydVuTJSaEcSKLhUkDPtaLBJf/B61mvBo4Ur5JiZdPfcTiF8r2FGqPo2T
	 MzDeGRnRqU6KHFMFwuEzNkpvKoQZX5xtYd6xrqnigt32YY2jjLWC8BhBuUaaPeNX9cXh7
	 re589wT5l9s9bX2MgIe+qYycKrDTnrP/pK5kWhVK4O2F3WLCDNlfhM8VyU9b9Ybn4K+8W
	 pzn/1XXTsO5GRFjvP0x6iLsJdbsw0jBDYDKYQC5ovr+l77XWYTUtd9f5FFF+Htpbqsg8U
	 9ZaF73VzBMS0jVdGtdB4RAOEsx2EQ8U+1dY/XtwaZpg49suvuR4X4Py9QKaELeVplcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buji5Z85;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2142B606A33A
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 07:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2142B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buji5Z85
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so55575eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 23:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455689; x=1797060489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61oMZ4gM+MXEJKRgVJ3CTPE18+KywuUuAcUWYpP6hOI=;
        b=buji5Z85qmUn5agvl8DQuxOvnp2Yetw5t2RJgY8Bj93K372RM0W8oiZKZ6rbieCwJl
         S1sNlTspLn/GovKD7rKgj6Ddxi33B74AYuizkbtrYHMUN5xXmGV1KPkmz7JB+zMrcxKS
         r0Q70JmSs/t7FVw0xDqeWMK7bKmpMx66bZcaSgN1tp8IJbVm/pL9PN0iSFYLO8+6vxJ1
         Kugxa0cby/QVpWdGKxkgWXf3WzNXDyXFnrfjRslpPv4DiiMbH0VgRPJjCUEwB1/6f7Zr
         K0qzWFipDts9urPzzACJBtGkhOFTx+qYVN5wVd/r9UTwz0cNMdiOtu8gGLFAXNXZcWWQ
         OAuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455689; x=1797060489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=61oMZ4gM+MXEJKRgVJ3CTPE18+KywuUuAcUWYpP6hOI=;
        b=aX7LW3LF/xnuKfZQjoAILxPDR1I3PFbZvnHSQwzCjzKN2L1PDdIdgdTgFaLdi1Lrpv
         cgVDZiFOO5+chBZsw3byQ6e8JeHtlrJDJg+ZJ3HAg43VZ50OqrdCHzj8InXmqUX/qGP9
         88E9oT/JJcm+UXWqmU5gkw6rVIPAPxS3l+b+t5CjovK6LIxgsczgOjxwd7biWyrePDnJ
         RMMTe+N4fMNObRobj3ERczIYb7/2gA9rQaG1gXB8cn4VmLxTpr3G3ufKhEkt9pYywIva
         JL4mFthcgpWQNnSMldlvIhRVn4E78OiyenfCDKf99+om+vgVFVMd9NjxK27oDT53b8zE
         q2KQ==
X-Forwarded-Encrypted: i=1; AL+hErHg/HRCbPsaNJXGGdDHVcY+Wy2BB1ruzmJbD+qwoWtMArogK3gyUZAPbvRO6wpuMARhZJkmLIPtcbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnHnynd/IlDDi5BDRROrHiwZnQwQgPRlb3OCXaU9hs3Ap2ZzZi
	BpnlmGsDPornNFwoZtfzjxZ0qWRN+1FESwxoeFqIjTtwjSnAIfkQRzTi
X-Gm-Gg: AZFdTZe+uRaFUrc3cSiq0beZABuVYs+EFhuBV/bV3suG+/WzEkfYqaEaXfwg/LdhWX4
	aXzLPUb8qW3KBUDtoxsUmCZnxTGp35qW7F0kgF0Mh/BNdTXWXFW2vHn8+222qaqPnDLDDJQS78q
	D9dIVBIWIQtwyjAcW+loEUv2rJ6B53TIPVDGoOZ84zX9yaBpEfmWDP52LLxLS74v4XrwcTV0G29
	7FFIYcHBptOg8JL9EladVjm1sLdc13zDwmLft3K/CH0BIyNnQV/t5yUg8OBpRGZ8zEf6TLt7dbO
	6zdXY7KSMbTRQhqaK/PHRUg/5J5LJR/dp4sRtVoUQp/CasG2Qr/hdWu4TbPuqS0EF99zP367R3Q
	zpEAEAyoVVCSoTOIJHVyZ36ewC3+dA/cHQiBFC2XwZJLhZuMc02HTwkjt7VRTZ75xhpJYbQPOLH
	HZTMvpoxCrL8LcqqlV4mMm2yA9L4wyVkicsI5q4jpyZ7CM/f8SGw+CKE3yoTDgIN0TKdlWJ/JLC
	oD/xUapsYXYcAKnLGBGj+2b6FCp8PBm/Man06quGWPlWw2qXQnRK6Belq0dMwleEt8HC4VQ3XqH
	59RoLJPj2ktb0eW7dbEVLSY+8EemKBaB9J1g0TM/4TeiAyXXgFDwxQhBeHEEUoUeu8Vlvc0=
X-Received: by 2002:a05:693c:26c9:b0:386:c990:c5a with SMTP id 5a478bee46e88-387521b159emr4295419eec.40.1796455689261;
        Fri, 04 Dec 2026 23:28:09 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:28:08 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v2 5/7] staging: iio: impedance-analyzer: ad5933: keep old values on failed writes
Date: Sat,  5 Dec 2026 12:57:25 +0530
Message-ID: <20261205072727.72026-6-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

ad5933_store() updates the driver's copy of a setting before it writes
the setting to the chip. If the I2C write fails, userspace gets the
error, but the driver keeps the new value.

For out_altvoltage0_raw (output range) and in_voltage0_scale (PGA
gain), the new bits stay in ctrl_hb. ad5933_cmd() sends ctrl_hb with
every command, so the next buffer enable programs the failed setting
anyway. For example, if echo 198 > out_altvoltage0_raw fails, the next
sweep still runs with the 198 mV range. For
out_altvoltage0_settling_cycles and out_altvoltage0_frequency_points,
the attribute reads back a value that never reached the chip.

Save a copy of st->settings before the switch and put it back when the
write fails.

This doesn't cover a write that fails halfway. settling_cycles and
freq_points are two bytes each, and ad5933_i2c_write() sends them one
byte at a time. If only the second byte fails, the chip keeps the new
first byte until the next good write to that attribute. The driver did
the same before this change.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v2: save and restore the settings as one struct, with the new
    declaration in reverse xmas tree order. Say what happens when only the
    second byte of a write fails. Depends on patch 4.
    
    Tested in a virtme-ng VM with a throwaway copy of i2c-stub that makes
    the next write fail with -EIO. The copy is test code only. I have no
    AD5933 hardware, so this does not show a real bus error.
    
    Before: echo 198 > out_altvoltage0_raw fails with -EIO but reads back
    198. echo 1 > in_voltage0_scale fails but reads back 1. After a buffer
    enable and disable, 0x80 is 0xa3, so the chip got both failed settings.
    A failed settling_cycles write of 1023 reads back 1020, but 0x8A/0x8B
    still hold 100. A failed freq_points write of 200 reads back 200,
    but 0x88/0x89 still hold 100.
    
    After: each failed write reads back the old value, and 0x80 stays 0xa0.
    The same writes without a failure give the same results as before.
    
    With byte 2 of the write failing, settling_cycles 100 -> 1023 leaves
    0x0664 in 0x8A/0x8B (400 cycles), and points 100 -> 511 leaves 0x0164
    (356) in 0x88/0x89. Both attributes read back 100. The registers are the
    same on the base tree, but the attributes read back 1023 and 511 there.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 6c6b087e3e26..6c795e537942 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -380,6 +380,7 @@ static ssize_t ad5933_store(struct device *dev,
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
+	struct ad5933_settings old_settings;
 	u16 val;
 	int i, ret = 0;
 	__be16 dat;
@@ -394,6 +395,8 @@ static ssize_t ad5933_store(struct device *dev,
 		return -EBUSY;
 
 	mutex_lock(&st->lock);
+	old_settings = st->settings;
+
 	switch ((u32)this_attr->address) {
 	case AD5933_OUT_RANGE:
 		ret = -EINVAL;
@@ -447,6 +450,9 @@ static ssize_t ad5933_store(struct device *dev,
 		ret = -EINVAL;
 	}
 
+	if (ret)
+		st->settings = old_settings;
+
 	mutex_unlock(&st->lock);
 
 	iio_device_release_direct(indio_dev);
-- 
2.56.1


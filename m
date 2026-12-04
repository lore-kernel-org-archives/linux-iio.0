Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355931;
	b=bP6R9/PVLtC4R9aLqWUBnIwuVOgWBEYLzvKEek3H0AyywFdUzlL7ihL2ffbHO55bphu1
	 KBkZMlb2H85NYs3PpbJS1PJgNF7SKogZ+B3VQyVVzfFAilvi3fQBeuV+6E5T8ORFVysEQ
	 qJSQXirmDY2eQuoCWIqCHPyKjT1kxnrovB+mbVu8peqFywRDUV+ziyqTlTKJ2mxFVEo4Z
	 R3XdEOWWhrVLu7WoTcIklMmsNZ0DlYfPI7Pbu9FP93CEpsAF0M0IBvGvCmOPJbZvs+8+C
	 x4B16zM6Gdn4rC0k0l8TsE4rUG/E90XhTuXC0gr8UNicb1ur3ynXw+k6FAjGx21dDpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
	b=t/cpW4ZlGeLEvZtdr4cIGa+E8SLDvJ4fikrXXsAYg6tB1VE+zhRHUjzX/BjMMzUmWDJN
	 zqK+cACc60hAWSIMJ1EG3FW28z1mJ45j8yz7lbcg8kI0Htt3mZY63PMXjiF1FdM1Kix2q
	 vn/mq71560QXyGvMpiLfb1gyFdcT3eiZoGRxxoB8N5Vur7tuTKDLcyBP0t4IdXUoYeuD2
	 Re1VohKtqUecqMBg95RmsO1xHWgGsPIv7MgMwp4lGEPvtkHkSLtgUhTVEjgNABFsxO/0O
	 GPiQAXR9FpreIaA6vf3F36F5Qwp78u73ftIb8ZQvdHAYQyGC8UE2sRWAgKxr3+7d8hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHkinndC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7A8606A32F
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 03:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7A8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHkinndC
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so461278a12.1
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 19:45:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355929; cv=none;
        d=google.com; s=arc-20260327;
        b=rJV7nst313S2BUmMvIvMXGaSPXwkoMMG5FJ6bwS/RcQo/gRwSxxTfKYI/L3g7CHNs+
         /OiPwaJiINq5QCV6LfpAVG2zwt92u6QKrcFuLDVl8EvyY7qOq7DaRMd07YruHQQd2YIY
         y5kihZHlYpOUSYZsVDSso5HaBkP9RucYZdM9ibbAJAPGR7tAz082wNzoCvbAmufGouaf
         fO83QBcS2h8eT7fhES/6rFRut4ZJiHUDWnN7gXf8d87JIxQkggnQYl1xk82VtLJYN/vr
         DxzdtUwAimE+UE3Ch7LVqUhOyDJBh4fX4LSowtpK+rc8P6f13LzCd72eS9NfFnzIW9tu
         vB+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
        fh=lg/d4ldpR6xxY3RZ3WK0LkD+wXxqfDAFHhHH2m8M1Zc=;
        b=FFibP4fiqRr4CrbsRpYxdxv+5lTyDMhRDvBdbP7yzuCCtKnKkxtDaBYsJ3F0s4Qd6e
         mgLjp0f49lyNjQkmPcbHGri1ruw14CqUavB0XpGfW84sjhUqd5VvrGr7SJp8ioS0Uhmw
         /cfRICinQ+RZNhSnMFisiR9KCEQBzalQFsjfXgFVnp6TGMcXm0zIH6rhaXFAFSYLq5OB
         1RO64Jk977ojM0yGZ+jWaIFIS4ONdvyqLseTGFOeuEBJKSyPvljCp2FV2Kqa1Awr8MEb
         beyZB0Gp8DJCibKeTXaNcMCtuxHKHRexmNGUe+DuZqvI7FdPjKa/emJcFTL0js6aFckc
         u91g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355929; x=1796960729; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
        b=mHkinndCZrcT9BIOXgvBsdaJ4rzrh7wB+25xIW0oF/YawNLFV7ECGHlk24LHQp1Wv9
         VTDcsLhJq+iLLGS0njdNtF35WN85Rb2vHrwzAtjoLxDbB5iEfFcjY33NToZsrapmROUe
         Z/a5GxV20iA9c9miiaEvm+NxPzMI/Tf2Ov5Nk0fJhA3F3ZbCBXtVdMVa3k/cv6cVfZpl
         qB8AqlzK9J2I8Cz7ieFUwV9bb8hT+PV7y06FYXlp08dTvx6mn1UJdnlWSkFSb1FifWJ3
         xOm13KWB9fjdxplyxlgSCl5JCPwXwDjnSnTUV3MEJajaJAyATXxBJYrFNSlxDl1jPTx2
         GrBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355929; x=1796960729;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
        b=BEAdLVm3i2IN2uxgwT6bN0ap8hD12IjDWazSC8EzaGtuNYiLfnBHEtuJkXeX1ZV7Ho
         aOSmKKGHMZQxltVciwotTyneZ9cQ4K4cNnl47i1rR7JRN2bcROGAR4WJXx/+Yh5xDsII
         lNbd1vqIaCRtiXliJdcIJIu6C5PuPJROihb60yGj/CHL6iCuJLF0uqLiAzqHIkHp/caN
         gsKXG8X81xk1BrjO5SKNHLtiz/EvNEH9JPUgWph3QPdbF0IYQwz2OY0j1f8YlHamQbTj
         8P8fb5VpXrUQgVgnW8vTo4CjjbRg66NVOrfSyoqiNujDScquPKAAugYGV3j2H9aXqYnQ
         geoA==
X-Gm-Message-State: APuU4Z8GPmUjbOLFXM4L7M3Tpa0bFAU13PVWdNFF3qFL0W00o3UTaEsK
	K8EM9aG85t9ZMY928DxqK7AOZs5kgQEWZ+zSFUqdAzEgrKKXfPTS300nt95723UEOuRMSYSF/xM
	LtIsDc1HYBvFNqA9kEO4/QdSOcjONpQHZtDpAt2U=
X-Gm-Gg: AZFdTZelNXzy5OFs5GuAfdYzp8E/ILYlsQk71aAS8ImGWEv6gSSYDMa1o/ba5Ke5BPC
	wtx4UqSxUyky45tU72qhB+w+uMfsLOHU+t53dnLM+ieGrG9ctgfhrorK3S+VskLgZ3sOywTG3GH
	/D8rlTiPrI42m/5tgXajh/X9MNjrHgMa7r+u/8tJfxZluoZXNlWlSxyxZ9TP3lNiXl7YncWLEwy
	XYlFX/nsutbqaOCrBl5C5RBaGyXlFVhY4t28P9OhTWnkwzqhe1OdZH8FwzwSSa0HFlFK8IpQb/w
	GoqZm5XsssXrIQdLnQL7gT9E4YkJlaqMHZMndzAn3NKms7Dx34muuH4WnlTXL+PxbpTNHCESStB
	UGOAPALow2xdqnC55ftoQNgUJsikKlNKcXMj4VMOrM775YWCKMh2w/49CddN2GKPF1euo1wUmS3
	q4whuNER6ZvkgOE1ZFIcw=
X-Received: by 2002:a05:6402:c9d2:b0:6bb:57ff:d5b0 with SMTP id
 4fb4d7f45d1cf-6bcc1d0ada4mr546199a12.26.1796355928961; Thu, 03 Dec 2026
 19:45:28 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Eric Westphal <bonanzaeric@gmail.com>
Date: Thu, 3 Dec 2026 21:45:17 -0600
X-Gm-Features: Aa3M54qYzpwdoU3-D5Mk0lqobZmw81Jx-ufcCh7VrDcNz8qzQCPMxs3xY5UumdY
Message-ID: <CAJP9nBe5HnVDvU0Uqb2=sonJLk=4JzY1r97nOQo+iaAcjT9m-Q@mail.gmail.com>
Subject: [PATCH] iio: pressure: bmp280: fix bmp580 buffer channel order
To: linux-iio@vger.kernel.org, "jic23@kernel.org" <jic23@kernel.org>
Cc: nuno.sa@analog.com, "dlechner@baylibre.com" <dlechner@baylibre.com>, andy@kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

MIME-Version: 1.0
Content-Type: text/plain; charset=3DUTF-8
Content-Transfer-Encoding: 8bit
bmp580_channels[] declares pressure at scan_index 0 and temperature at
scan_index 1, matching enum bmp280_scan. The original triggered-buffer
support filled data->sensor_data[] in that order: pressure at offset 0,
then temperature.
Commit 872c8014e05e replaced the array with a stack-local scan struct,
but declared the fields as temperature then pressure. The memcpy
targets stayed correct, so the pushed buffer has the samples swapped
relative to scan_index. Userspace therefore sees temperature counts in
the pressure slot and vice versa.
On a BMP581 this was observed as buffered values of about 26,800 Pa and
98 =C2=B0C while the sysfs in_*_input attributes correctly reported about
100,601 Pa and 26.2 =C2=B0C.
Reorder the struct fields to match the scan_index mapping, as the
bmp280, bme280, bmp380, and bmp180 trigger handlers already do.
Fixes: 872c8014e05e ("iio: pressure: bmp280: drop sensor_data array")
Cc: stable@vger.kernel.org
# Replace the placeholder Signed-off-by before sending (do not use
# Eric Westphal unless he is the submitter and agrees to the DCO):
Signed-off-by: [Your Name] <your.email@example.com>
---
 drivers/iio/pressure/bmp280-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/drivers/iio/pressure/bmp280-core.c
b/drivers/iio/pressure/bmp280-core.c
index 3940b8e..6f3c3a8 100644
--- a/drivers/iio/pressure/bmp280-core.c
+++ b/drivers/iio/pressure/bmp280-core.c
@@ -2625,8 +2625,8 @@ static irqreturn_t bmp580_trigger_handler(int
irq, void *p)
  struct iio_dev *indio_dev =3D pf->indio_dev;
  struct bmp280_data *data =3D iio_priv(indio_dev);
  struct {
- __le32 comp_temp;
  __le32 comp_press;
+ __le32 comp_temp;
  aligned_s64 timestamp;
  } buffer =3D { };
  int ret;
--=20
2.47.3

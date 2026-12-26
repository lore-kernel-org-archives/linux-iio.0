Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303639;
	b=ukXCCWHFN3BX97Oavc/9sVEZlSCGadxb5lQIng8paMEJjTMyZd8KcXH7N0s3IPs6JCG0
	 spcUwZxtp1nNGN2AJMU7XJ/XqelRpQerIE8JzFsLaK/go/0MeFOZMoybVIjoG4wc1dR+q
	 ASbMqRMk2z6fji5rwPZqCzKBWC6+zNS+EgeRcJJvbmFAQArdjMicyYJpzZlQBaDomHlPV
	 J96Gat6qjY5Vmhh4H+Xq2w+0PW+3GSdt3o/jcfFJk17UhCIgyI0n/Kk5tXP55YW3HcycZ
	 daZ8dHKGK8S6P8XLUtLQNCdDgbZ6AYD0hfvWfe3X5UeqzSMl8PznPqSBJXze2AfcjOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lgvOy5AT5skBI7rtvISpfJawIRAeZPMfNkYKsVZReOs=;
	b=cSfDIgV+AObxdxfBSydw9tfuO0lPWG1XmLGicgiIZ8HcuUPIGha4PTTGWlqR+HhQ8Bso
	 3c8HaKPc3AIQUnvbHp5BnYCQyPfPufocjafD1jL/n0WoTqbqckYSAEEDT/pSSzvHUME9+
	 NDXVgPbE+T8ibxJHa67Z+J+oxfI46TzDxF7ho8MrpmtHvIrbQiXo2tbCCiGzt4FneTHj9
	 gvNaeOcp4tX52oaB6xc+IHYsy9BPpIJQo+Jj06n5q3u//n2zfVMI4JIKst2LGqzq9CL7w
	 cZnp0On39U2LfRibQh5sNTZNx14EaRLeDcATawOshFPww0eWsf3f4z975NuD8ssOqPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgRYUPJo;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46FE606A320
	for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 16:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46FE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgRYUPJo
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so2712310eec.1
        for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 08:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303638; x=1798908438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lgvOy5AT5skBI7rtvISpfJawIRAeZPMfNkYKsVZReOs=;
        b=hgRYUPJoAdl/p3RtB2tJ/h1/+HjBy/jAngw3CIaGg4QhLgjPW8phqvHYhnZi23mBiL
         y9ibtO3SW2Jifp4njqOnqs6fwbpLCgjkDybrA+4Mu3DkfzIBhyU/M1Hh9XaKSU9qAEMJ
         Wc427+97EF7dZ4sNrDr5Ub58vPDAJguXNRrD4yZzbR3ntoR9rxGpaEGK595NW2vwGIcF
         8KnEAlC0xrXNRTBn3fHUCn9hi2J0A+SRm6C+JOyu/KccjjTfIPGNjfDzXHoufOiGsbRj
         xsjEBzOuXawDlxnBj4GAW8bFFxAcESxV+35av4MN5PSUmA4JCRWb7eDhPc3KDTDIRktW
         XoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303638; x=1798908438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgvOy5AT5skBI7rtvISpfJawIRAeZPMfNkYKsVZReOs=;
        b=yEe2qWKVv64FS7R6JbKLcDc6MiS8Sd77Jx2x8bueabDuPvHrMxxPX+ug4bbvF+9gDS
         HJ5in/QgCDzDOR+gjEj+jsR9ipZulFpaJKBowCw5NiAk6VIDvL2pMjcrrDe43XNPM4yp
         E+cno29VMDaU/nFPKmxCpGv1W4VuO06WSY7LUdHv8PTtQ22QId5zEbRKRqza5Mz1C721
         1jM2i49ozPTV/oyGU8e/l/O85Lr85aRFbwliiPJsl16tZ9QLyt22IK1DjbCWApt6+MaL
         MgZf6ZoT/8l6wEERMfm6NFNk+ANeN8RtdExbHP9AMtrOGSDeIIIHh4IJRLRe8dXfnuPb
         DLcA==
X-Forwarded-Encrypted: i=1; AL+hErGzz/6xTR0x7u7NCFmiumBmw/nTFSffgX9qiG/pHlDLLdMD36ZmWqPVj5noHjaUDTjhZ/No6kjNRhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcMumvkgSQAiJyzFWq8qqi0jmruRWae+yTDjTtwtPr6S8sAdGs
	qlzKRIea1+cP/bLekjCJLzwDDFJJ7MDRL0XdaTBwV0sV/96p6mL2ui/K
X-Gm-Gg: AZFdTZfiMKws0/8QJpkFVdbBuIF00AAt/7MgY3SnTMVAWLeffiXAbQmaWgvain/ueSP
	HRivDRSPJhzV3z4CF3Ay3NxXWNjkDoJYirA06jixmO5997ofKkHwJ/Rnx0Y82I9smtYI4mPr1ac
	EORymJLPcVM+jzwPulxWldfjI3eVhi8xVpKMUhsm4Or0Tv1QYcn4qiXB1bb4UuVclygPJEgJYx2
	gKt1YNYgLXiXhVJFTA+ZS5lW6vQdTrLRdKkaX7S4V54YE4fTUO/QMXMtza97ZCi9svdAzjvNAKf
	ZR0ZDerquc6v1eRx38om6Tpre6cqzKL2qrZ7VGX0HxJxBPR2frsrlc/EpCaWShAfHYtQHFzojdH
	Tf/2o62sdhmA/lHssBTKSdSp3Rmc/vYTA6M0LiHmLHsjH5GTJ1gq7KLmaURF1SrZjo3+nZySzUs
	VD/mYGf77iIiS9CC38QDYlr9jTWrAVpBWkpyGyN0vbxmIteSPyR+Cm9btdAix4IUWw5Kis/Qmnh
	S9xeytgc3DXodHhJiEfFyBzTX8xvUvLppUEXONzMg/o7fRrvX+Ows78ZVsJVDlIweBCRceWmAWo
	nNep6sQMmyOkbP7rp+guVm+ntMYoYDqZwX8pXAQBTCGTKQ==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr23215454eec.27.1798303637895;
        Sat, 26 Dec 2026 08:47:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm36270713eec.25.2026.12.26.08.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:47:17 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: sensor-hub: validate report size in sensor_hub_raw_event()
Date: Sat, 26 Dec 2026 23:47:11 +0700
Message-Id: <20261226164711.1326572-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

sensor_hub_raw_event() advances ptr across report fields using the
descriptor-computed size sz = (report_size * report_count) / 8 and
passes (ptr, sz) to memcpy(), kmemdup(), and callback->capture_sample()
without checking that enough bytes remain in raw_data. A short HID input
report therefore causes an out-of-bounds read past raw_data + size.

Compute the total expected payload length across all fields before
entering the processing loop and return early if the received report is
shorter, avoiding both out-of-bounds reads and partial updates to
callback or hsdev->pending state.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Validate the total expected report length upfront before taking the
  spinlock or invoking any callbacks, avoiding partial data_fifo or
  hsdev->pending state updates on truncated multi-field reports.

 drivers/hid/hid-sensor-hub.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index f3592df1a8db..329f2b03623f 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -545,6 +545,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	int i;
 	u8 *ptr;
 	int sz;
+	u64 expected = 0;
 	struct sensor_hub_data *pdata = hid_get_drvdata(hdev);
 	unsigned long flags;
 	struct hid_sensor_hub_callbacks *callback = NULL;
@@ -560,9 +561,20 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	if (report->type != HID_INPUT_REPORT)
 		return 1;
 
+	if (size <= 0)
+		return 1;
+
 	ptr = raw_data;
-	if (report->id)
+	if (report->id) {
 		ptr++; /* Skip report id */
+		expected++;
+	}
+
+	for (i = 0; i < report->maxfield; ++i)
+		expected += (u64)report->field[i]->report_size *
+			    report->field[i]->report_count / 8;
+	if (expected > size)
+		return 1;
 
 	spin_lock_irqsave(&pdata->lock, flags);
 
-- 
2.25.1


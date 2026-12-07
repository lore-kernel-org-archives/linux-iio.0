Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628321;
	b=w+OCjBET4x7uVS/RaAV1MzL2QpDq8dLJ0QJXf+5cHwyopwPlOIZlkpy+VjfEiGECW/pP
	 qeW8O80x7hIS3OWpLt936h5ajzGX1kN17eTHDD0u+dKYl6Fe+JCWy6G/HGIjN0opUt2xA
	 YJEwdBro4zYEPFa+/22qL94I8oqsVAd8GpF72N4Jbq8tg6G31WTQa9LL9U1EeVREb0Z7i
	 hgKwgq4AJ92QZWi2D9Ay7qri3rcLWDCWjlUtOLdbd5wJfQiQTSFg31zN30KIZCrZo3fw5
	 6dNCL/Gumcep2oMH+uT1Lp4Xjq+iE/fiN+Iv1BEib29xzLmBVxI4DKtFJ1Q0KviJ5ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628321;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YZdf4EXYLgf+TFyO+t+uBPJhfNqhl2AY3xPPud4QLRw=;
	b=U1+Hmm5Y24QdaDA+wgE2mm2vk1uynCfqonmRNxInIb+/110B+CcauqJujdBj+7KeIeKb
	 NoRFyrWDG0bmNuyW/diLRA+dWFFg2KPPoYgdg4/V/GfkMyWVF9N4O0RTmkX48HqhtjEFw
	 70u1XoQ0V2//OyO9G6WDaVEQh0Z9qh6ndXycCS5kKTcaYBhQ54QbNWnlQH20Cg+cL0U1G
	 lyV4UdbgLJ+RpeXhHZqiguJJr/QkpBmJ4B/lyfJ1cBBeBe7/c/X7Ksi0q+NR5sDpWnlpR
	 JLfdlUjhE4becJvuP25zK87CzG5cgUBl61ZbcQldmbqqeMWZA1yBpDdfjm7DUWfsoog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dA9i6Cto;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=hAcbT2c6;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F09606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 07:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dA9i6Cto;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=hAcbT2c6
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k4LO2058309;
	Mon, 7 Dec 2026 02:25:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=YZdf4EXYLgf+TFyO
	+t+uBPJhfNqhl2AY3xPPud4QLRw=; b=dA9i6CtoEXuWOZzXuHF39HWSEWF1rUe0
	lbjiE3kRew/XxxMD6w/ZW5pG/pNPZp68ZpUZUV0Idm63TItJlUS4DmPvcuLp3XOR
	49vUU+PmU8ARYbPGu9EBNKrxEqglYlyHg24cuKHR6GfVhz1koUeR87gHVywlH1xm
	cWMnEuQUM0VtXolql7saX8X0Q3guwNIWHhHbJfivoSKCYaxagf8+lNtoUTO6Ow0M
	57UYXxPei4nLoxUyGMEoAp5Igvk6V11Dw/Y/ny/Sa/XPSEEWNnJZxo2uoAijgo+V
	/EgxSO/1RRk71nstmqIVpupkMOECu4aQDtg5DpEPbbrW/NKcycY3Hw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=YZdf4EXYLgf+TFyO+t+uBPJhfNq
	hl2AY3xPPud4QLRw=; b=hAcbT2c60Jf074tnFbqZ/HfVTQjtKVNER8ueO8EXOtX
	EyWv4lKXByjXbPxDL7b7sL6AdTTIbS++4KEPxaKXivhsGuS2CkMlCfXpj/L0gT0P
	bClbqRPXb/6cJwYUNsvZByuBXrSnnmGK6PPmigFzQnOb0OBvLKdYeaz+lGLgNmmS
	WzTsLI+FrJfxousBOKR50s3VHYLFlKuqmiuuUtGDhf+Vz8x0aEBbAq190diIMDF9
	BKTbDLxh6iDbGZZu0Zjt2zSnUaw5jvLBLgijLZougQPIOa5CyBNLtsznVz/iFk6c
	5DoHKEoUb5vfeZizYdD+EVssmG9wh8kZPKLldibnwvg==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jd4tmcbdw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 02:25:10 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6B77P9EG050116
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 02:25:09 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 02:25:09 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 02:25:09 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 7 Dec 2026 02:25:09 -0500
Received: from JGERONI2-L01.ad.analog.com ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B77Ovpa020613;
	Mon, 7 Dec 2026 02:25:00 -0500
From: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
To: <jic23@kernel.org>, <linux-iio@vger.kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>,
        <Michael.Hennerich@analog.com>, <andy@kernel.org>,
        <joshua.crofts1@gmail.com>
Subject: [PATCH 1/2] iio: temperature: max30210: drop stale STATUS flags before enabling a source
Date: Mon, 7 Dec 2026 15:24:48 +0800
Message-ID: <20261207072449.840-1-johnerasmusmari.geronimo@analog.com>
X-Mailer: git-send-email 2.44.0.windows.1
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
Content-Type: text/plain
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX7k1d1Ej9jVDT
 UfY4ZYRYEdvMLP3OQJTDlBoeyZA3dtQC5RT2NtmB88PiMglFL6byLkRUVPHqMQE4OaeO3ulaBex
 AkW5To8TF7SCIYrgmKZeXYd968yP3Daa4AcqLabWdHqBk3s3Y//8
X-Authority-Analysis: v=2.4 cv=Woy+otfv c=1 sm=1 tr=0 ts=6b165f56 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8 a=7om9AbZGShWSJvKZq8kA:9
X-Proofpoint-ORIG-GUID: Jy8DA5RvMl5rbGWRBUpkMmnA4E_BOeE6
X-Proofpoint-GUID: Jy8DA5RvMl5rbGWRBUpkMmnA4E_BOeE6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX9XQ+DgCY+N4R
 REaV8bK9n7Bd7U/RR3TufcKmMu9gwlzO+LucZyp34M11EgnCd1WxXPjN3QvF4JmwBINcEtjpL83
 cno5uW6NMSzhaRd7d35uxtdlnPhof58IJrcg0m9EspK5buva+teXkPsKsCwyvHJ+wbDOBiEy4Nc
 CjIakfWMu1mnoy1or5qyxj2IsVDhCuBOLYRHi1wYSa2+1nsboGJGuX1D1iZrAGDPpqred9SXIns
 x9C+0GC9QwGklzOAgblDId0GS0WItY7UGvCvYqnKOO29Cx2Is047kGuQ9vEfOsIei9gFCH1Smvj
 VZZlYe2fLdUla6YT4Z8nadTEujePmW4pwwXu/ZmvH8GLhp9mhs5a/Ltqv3pvPXvRYlPJqdHJsN3
 5JG1RpaBDHd8bGfaRkKMC2H2wWgQEKgMi4XsfjPHuPrTZaIdD0Y50yZ/SZjcE68EUTTQgPhVJQG
 SyGfWTjLKGxIWpuS7dQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070019

STATUS latches the A_FULL, TEMP_HI and TEMP_LO flags whether or not the
matching source is enabled in INT_EN, and is cleared on read. A flag
that was latched while its source was masked stays set, a stale A_FULL
even survives a FIFO flush, and is then serviced together with the next
real interrupt. That can push a spurious threshold event right after a
threshold event is enabled, or make max30210_fifo_read() read a full
watermark from an almost empty FIFO.

Read STATUS through a common helper that drops the flags of sources
which are not enabled and services the others. Use it in the interrupt
handler, in postenable() before the autonomous conversion is started and
in write_event_config() before a threshold event is enabled.

postenable() used to skip the STATUS read when a threshold event was
already armed, so that it could not swallow a pending TEMP_HI/TEMP_LO
flag. The helper pushes those events instead, so the read is now always
done.

Take st->lock in the interrupt handler so that the STATUS handling of
the handler, postenable() and write_event_config() cannot interleave.

Reported by sashiko.

Fixes: 748813403868 ("iio: temperature: add support for Analog Devices MAX30210")
Signed-off-by: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
---
Follow-up to the v7 series applied to the testing branch, as discussed in
the v7 2/2 thread. Applies on top of commit 748813403868.

Tested on a real MAX30210 (Raspberry Pi 4, 6.12 based vendor kernel, no
KASAN or lockdep), build-tested against iio testing. A test that arms a
threshold event or starts the FIFO with a stale flag latched fails on the
applied driver (spurious LO event, short FIFO read with "Invalid data")
and passes with this patch. The buffer/event enable and disable
sequences in both orders, 80 rmmod/insmod cycles with live interrupts
(60 of them timed to land within about 250 ms of interrupt traffic), a
20 s hammering of events, thresholds, sampling frequency and the buffer
together, 15 removals under that load, the no-powerdown-GPIO
configuration and the probe without an interrupt were re-run with this
change.
 drivers/iio/temperature/max30210.c | 70 ++++++++++++++++++++----------
 1 file changed, 47 insertions(+), 23 deletions(-)

diff --git a/drivers/iio/temperature/max30210.c b/drivers/iio/temperature/max30210.c
index 5f704bf9a8480..b9ab6155caa98 100644
--- a/drivers/iio/temperature/max30210.c
+++ b/drivers/iio/temperature/max30210.c
@@ -228,50 +228,72 @@ static void max30210_fifo_read(struct iio_dev *indio_dev)
 	}
 }
 
-static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
+/*
+ * Read and clear STATUS and service the flags that are enabled in INT_EN.
+ * Flags of sources that are not enabled are dropped: STATUS latches them
+ * whether or not they are enabled, so reading it before enabling a source
+ * discards a stale flag. Returns the number of enabled flags serviced or a
+ * negative errno.
+ */
+static int max30210_service_status(struct iio_dev *indio_dev)
 {
-	struct iio_dev *indio_dev = dev_id;
 	struct max30210_state *st = iio_priv(indio_dev);
 	unsigned int status, enabled;
-	int ret;
+	int ret, handled = 0;
+
+	lockdep_assert_held(&st->lock);
 
 	ret = regmap_read(st->regmap, MAX30210_STATUS_REG, &status);
 	if (ret) {
 		dev_err_ratelimited(&indio_dev->dev, "Status read failed\n");
-		return IRQ_NONE;
+		return ret;
 	}
 
-	/* STATUS flags are set whether or not they are enabled in INT_EN. */
 	ret = regmap_read(st->regmap, MAX30210_INT_EN_REG, &enabled);
 	if (ret) {
 		dev_err_ratelimited(&indio_dev->dev, "Interrupt enable read failed\n");
-		return IRQ_NONE;
+		return ret;
 	}
 
 	status &= enabled;
-	if (!(status & (MAX30210_STATUS_A_FULL_MASK |
-			MAX30210_STATUS_TEMP_HI_MASK |
-			MAX30210_STATUS_TEMP_LO_MASK)))
-		return IRQ_NONE;
 
-	if (status & MAX30210_STATUS_A_FULL_MASK)
+	if (status & MAX30210_STATUS_A_FULL_MASK) {
 		max30210_fifo_read(indio_dev);
+		handled++;
+	}
 
-	if (status & MAX30210_STATUS_TEMP_HI_MASK)
+	if (status & MAX30210_STATUS_TEMP_HI_MASK) {
 		iio_push_event(indio_dev,
 			       IIO_UNMOD_EVENT_CODE(IIO_TEMP, 0,
 						    IIO_EV_TYPE_THRESH,
 						    IIO_EV_DIR_RISING),
 			       iio_get_time_ns(indio_dev));
+		handled++;
+	}
 
-	if (status & MAX30210_STATUS_TEMP_LO_MASK)
+	if (status & MAX30210_STATUS_TEMP_LO_MASK) {
 		iio_push_event(indio_dev,
 			       IIO_UNMOD_EVENT_CODE(IIO_TEMP, 0,
 						    IIO_EV_TYPE_THRESH,
 						    IIO_EV_DIR_FALLING),
 			       iio_get_time_ns(indio_dev));
+		handled++;
+	}
+
+	return handled;
+}
+
+static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
+{
+	struct iio_dev *indio_dev = dev_id;
+	struct max30210_state *st = iio_priv(indio_dev);
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	ret = max30210_service_status(indio_dev);
 
-	return IRQ_HANDLED;
+	return ret > 0 ? IRQ_HANDLED : IRQ_NONE;
 }
 
 static int max30210_reg_access(struct iio_dev *indio_dev, unsigned int reg,
@@ -397,6 +419,11 @@ static int max30210_write_event_config(struct iio_dev *indio_dev,
 	 * of whether the FIFO buffer is also enabled.
 	 */
 	if (state) {
+		/* Drop a flag latched while this event was masked. */
+		ret = max30210_service_status(indio_dev);
+		if (ret < 0)
+			return ret;
+
 		ret = max30210_autoconv_get(st);
 		if (ret)
 			return ret;
@@ -606,21 +633,18 @@ static int max30210_buffer_preenable(struct iio_dev *indio_dev)
 static int max30210_buffer_postenable(struct iio_dev *indio_dev)
 {
 	struct max30210_state *st = iio_priv(indio_dev);
-	unsigned int status;
 	int ret;
 
 	guard(mutex)(&st->lock);
 
 	/*
-	 * Clear a stale A_FULL so it cannot fire on the flushed FIFO. With
-	 * no autoconv user no threshold event is armed, so STATUS holds
-	 * nothing worth keeping; otherwise leave it for the IRQ handler.
+	 * Clear a stale A_FULL so it cannot fire on the flushed FIFO. A_FULL
+	 * is still masked here; pending threshold flags of armed events are
+	 * pushed as events instead of being lost.
 	 */
-	if (!st->autoconv_users) {
-		ret = regmap_read(st->regmap, MAX30210_STATUS_REG, &status);
-		if (ret)
-			return ret;
-	}
+	ret = max30210_service_status(indio_dev);
+	if (ret < 0)
+		return ret;
 
 	ret = max30210_autoconv_get(st);
 	if (ret)
-- 
2.34.1


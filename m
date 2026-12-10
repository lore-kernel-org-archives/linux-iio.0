Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899847;
	b=a6BPTa9PkYDPmZZ4gAJ5SCGNIoUFpJu+V+KTvUhmHv9f7KtYyhbQhm1WWXdEichR57g9
	 eHCFwbRHFozh1nqy5xXOzYM4VCvIavxP9loTJnIp0/0QcsCuctUhw29mKhFqaa7/tTa83
	 bmfrxAbodZyeOeBH1Tl8nNDzQj2EzpHwgfvAEhwZRlzk8NDbnjK/gVbHyXmwYzT1La1fe
	 maNpM3OTQ67NjoaVS2MCsmePHwjPv3jXiyJ9RXbl75kLTAnH+1i0Oc7A0/+9J3eVFGDoo
	 QU7YQk1z4ZX13/w9+MlpAGGlSBYoB4ugn1HQ5kh0M9CQifIhLy4iwAVVRc8+nnHYUig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899847;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gNIiJ6w9hcBw6dr1pqkIh1IXhh3uhHQlIXFfcRaPOww=;
	b=eqhj2WiYUCgxuDdv0mTO3Td9Fw4M9+eQfFZ6zwrlRUy2uDv6INfxTq7E0+BXyQTVoH36
	 xlU+rTUgAOd5Sa2bl2c8T4lTz/g3EpxnaW3orpxM+6+Fr4i4zg1NmKtZ6DyE/zGkeoAd1
	 tS2JCPE0kV3ZVcWOrSxAYg5w0h86UUtxjsr8KBDhBznQab2Ud1QJOHNnTH6ldWWC3udOA
	 6Ozv1y9dk9eZNt7TBRYEJG8RQpPDKGj6izhqLRI1/zvMWv+Snfg9KdGoB++qu/B17kmFD
	 cCqXBCqVfPihMD8YMlRBwouY1/4fkof543+W84aAt/eJoyn/gdBCkybCFWCSgGBBBfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=aVhB1GKE;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="Nqt4dU/3";
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4414C606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 10:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4414C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=aVhB1GKE;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Nqt4dU/3
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6YeX42112132;
	Thu, 10 Dec 2026 05:50:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=gNIiJ6w9hcBw6dr1
	pqkIh1IXhh3uhHQlIXFfcRaPOww=; b=aVhB1GKEtsvpZCs8GFIWMf09eRlSOGDY
	tGJb2iN+ewrCx1QfJ6TLXn5krcJEH/OPgRdUboRpbzM339TshPeEAHvadpsSeQ7v
	uTbyk/ytHaR11rIjCmq8+zlpANhVDOd7uTWjLTAgfAeYMCqoGx9y8S6T3zwhtd2w
	hI+AhqGLYsw3aJ1MNlDoVCOKZy2sQt35lrzTBIobu+TguAP61X4k6W3BMXEuFXjd
	98BeZS5RTbxBYAqGX8RimvguVLmTgXxhvpZcgwtVtHjZPuwdMm7FlNhcjwUSXaX/
	wJ0xP9rIfucXdrOR7/YUupdQOlfHr9eA5TOksOSVwmCkFkEhI7hsew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=gNIiJ6w9hcBw6dr1pqkIh1IXhh3
	uhHQlIXFfcRaPOww=; b=Nqt4dU/3Tqnqxfe3W60v8X2vbA7bBVnckv5Ka67Y3vQ
	MRmHhnvps7gsLbrFpvDTHEJbTv39boLAP4qblLSVr/q+cwzx6l9/qvV8yrE+Yi5Z
	feZvn8baFbJBgN34DAar8yE25CuEVi25z1XZffW11BEBaof9/6fOCf23vqEvkL35
	mlYWEHcJPnREkhmDq7lrbTtWt+cT6zu38iuTNsVummUuDJMDNvqCG/IthKrOWEyp
	M4SA0s3HyQLUoZGHjXjPPKCAlKTEL29Qg+hTeLmcBbOJ4Qp/5unxXOiiwTbaf+UQ
	XejusssFD4tyxQdVjzPXinQJb2BejdR0i1n6KDXAKKA==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jeqn6j3k3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:50:43 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BAAogr3046898
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 05:50:42 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 05:50:42 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 05:50:42 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 05:50:42 -0500
Received: from JGERONI2-L01.ad.analog.com ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAAoTi7013702;
	Thu, 10 Dec 2026 05:50:32 -0500
From: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
To: <jic23@kernel.org>, <linux-iio@vger.kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>,
        <Michael.Hennerich@analog.com>, <andy@kernel.org>,
        <joshua.crofts1@gmail.com>, Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2 1/2] iio: temperature: max30210: drop stale STATUS flags before enabling a source
Date: Thu, 10 Dec 2026 18:50:20 +0800
Message-ID: <20261210105021.426-1-johnerasmusmari.geronimo@analog.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXxyIln+J0oEkV
 r4Pzqrt5ZtiuknsATwcjLKsyzd5OxEkm1JOBjmBr6oN7MJoNeUCwgDMPrMfGLD9QQcugkyAqFx2
 aVWfci8rZ+VNbByJoVVpufgr6/vc8oDC/upgCEIJl5sPcvq6NL/Nr0YeyXPZvLFeMVF6qmkYG/2
 6B0aUqGrT57VN8D9culzGqssrdxuyrDPkt2FkgyHnjpxfyUc9J7qiDc7QvcF1y1fqp9dxUYPKY2
 abA9KPPqFuFMn/VLtPAeTOd4En5YN3sOgqA5YpV9wYE3ZprBb6ya6S7au4MSlllIAIpRLXVP5ir
 G51SV7cwSyr2F+BKXwFqyU9DexTJBP/KutTUnGdSMhvA+vPHlKEdxSPLt5WXFfmvMpPHlY8ayIC
 hIbW4b3u1mLppqfhnXrUp0Su5CgsWx3JXtoQXTvTxsfxOvAdYt3CEvDj9dl9b6kwgg6ugaRChDZ
 UsQ3TDqfR2tbpZQTOhQ==
X-Proofpoint-ORIG-GUID: myn3sQTSJj8Mi_bAsMpZm8OC1AO-QKQo
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b1a8403 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=Z0pTeXoby7EwIRygza74:22 a=c92rfblmAAAA:8 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8
 a=7om9AbZGShWSJvKZq8kA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXw3hQzvUNe3vf
 w8ge9WP0mR3QqG/h/y2U6zsf9tL4HkmCsOI7ArykEWh7T/4vE4lzgLPrDpGym9Oa1MGkIHRUxTF
 HqvI8YUP1ktqaNlvl9SYL1Vy4aqPVbj5KbiyS07A/f+aUPIP/z75
X-Proofpoint-GUID: myn3sQTSJj8Mi_bAsMpZm8OC1AO-QKQo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 malwarescore=0 bulkscore=0 clxscore=1011 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

STATUS latches the A_FULL, TEMP_HI and TEMP_LO flags whether or not the
matching source is enabled in INT_EN, and is cleared on read. A flag
that was latched while its source was masked stays set, a stale A_FULL
even survives a FIFO flush, and is then serviced together with the next
real interrupt. That can push a spurious threshold event right after a
threshold event is enabled, or make max30210_fifo_read() read a full
watermark from an almost empty FIFO.

Move the STATUS handling of the interrupt handler into a helper that
drops the flags of sources which are not enabled in INT_EN and services
the others. Use it in postenable() before the autonomous conversion is
started and in write_event_config() before a threshold event is enabled,
so a stale flag is cleared before its source is enabled.

postenable() used to skip the STATUS read when a threshold event was
already armed, so that it could not swallow a pending TEMP_HI/TEMP_LO
flag. The helper pushes those events instead, so the read is now always
done.

Take st->lock in the interrupt handler so that the STATUS handling of
the handler, postenable() and write_event_config() cannot interleave.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261125025425.1176-1-johnerasmusmari.geronimo%40analog.com
Fixes: 748813403868 ("iio: temperature: add support for Analog Devices MAX30210")
Signed-off-by: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
---
Changes in v2 (v1: https://lore.kernel.org/all/20261207072449.840-1-johnerasmusmari.geronimo@analog.com/):
- Credit sashiko with Reported-by/Closes tags instead of a sentence (Andy).
- Let max30210_service_status() return irqreturn_t again, as the original
  interrupt handler did, so the handler is a plain return of the helper and
  the diff is smaller (Andy). The callers that only want to drop stale
  flags ignore the value; a failed read is logged and the register writes
  that follow report a dead bus.
- Not changed: lockdep_assert_held() stays as in max30210_autoconv_get()
  and _put(); __must_hold() would need the state pointer as a parameter
  while the helper gets it from iio_priv().

Follow-up to the MAX30210 series, now in the togreg branch of iio.git.
Applies on top of togreg (3d5fc6629ce1).

Tested on a real MAX30210 (Raspberry Pi 4, 6.12 based vendor kernel, no
KASAN or lockdep); this version is only build-tested against mainline.
A test that latches a stale TEMP_LO or A_FULL flag while its source is
masked and then arms the event or starts the FIFO fails on the applied
driver (a spurious threshold event, or a FIFO read of a full watermark
logging "Invalid data") and passes with this patch. Also run with this
patch: the FIFO stream with a fresh first sample, the watermark clamp,
threshold events in both directions, 50 buffer enable/disable cycles,
the buffer enabled with events already armed and the other way round,
20 and 60 rmmod/insmod cycles with interrupts firing, 20 s of toggling
events, thresholds, sampling frequency and the buffer together, and 15
removals under that load.
 drivers/iio/temperature/max30210.c | 39 +++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/temperature/max30210.c b/drivers/iio/temperature/max30210.c
index 5f704bf9a8480..aa4b8ecc1e980 100644
--- a/drivers/iio/temperature/max30210.c
+++ b/drivers/iio/temperature/max30210.c
@@ -228,20 +228,27 @@ static void max30210_fifo_read(struct iio_dev *indio_dev)
 	}
 }
 
-static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
+/*
+ * Read and clear STATUS and service the flags that are enabled in INT_EN.
+ * Flags of sources that are not enabled are dropped: STATUS latches them
+ * whether or not they are enabled, so reading it before enabling a source
+ * discards a stale flag. Read errors are only logged here; the callers that
+ * enable a source go on to write the device and report a dead bus there.
+ */
+static irqreturn_t max30210_service_status(struct iio_dev *indio_dev)
 {
-	struct iio_dev *indio_dev = dev_id;
 	struct max30210_state *st = iio_priv(indio_dev);
 	unsigned int status, enabled;
 	int ret;
 
+	lockdep_assert_held(&st->lock);
+
 	ret = regmap_read(st->regmap, MAX30210_STATUS_REG, &status);
 	if (ret) {
 		dev_err_ratelimited(&indio_dev->dev, "Status read failed\n");
 		return IRQ_NONE;
 	}
 
-	/* STATUS flags are set whether or not they are enabled in INT_EN. */
 	ret = regmap_read(st->regmap, MAX30210_INT_EN_REG, &enabled);
 	if (ret) {
 		dev_err_ratelimited(&indio_dev->dev, "Interrupt enable read failed\n");
@@ -274,6 +281,16 @@ static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
+{
+	struct iio_dev *indio_dev = dev_id;
+	struct max30210_state *st = iio_priv(indio_dev);
+
+	guard(mutex)(&st->lock);
+
+	return max30210_service_status(indio_dev);
+}
+
 static int max30210_reg_access(struct iio_dev *indio_dev, unsigned int reg,
 			       unsigned int writeval, unsigned int *readval)
 {
@@ -397,6 +414,9 @@ static int max30210_write_event_config(struct iio_dev *indio_dev,
 	 * of whether the FIFO buffer is also enabled.
 	 */
 	if (state) {
+		/* Drop a flag latched while this event was masked. */
+		max30210_service_status(indio_dev);
+
 		ret = max30210_autoconv_get(st);
 		if (ret)
 			return ret;
@@ -606,21 +626,16 @@ static int max30210_buffer_preenable(struct iio_dev *indio_dev)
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
+	max30210_service_status(indio_dev);
 
 	ret = max30210_autoconv_get(st);
 	if (ret)
-- 
2.34.1


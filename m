Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145705;
	b=yObQxBNJZ6xlxab+WDZqL63GZcn0Nr9NXW3+0yEF+xsRed1PQhEQ8gdt6grkzf683plg
	 LhVe6Sfgp/Ythcwb+bn6h+2pl0g3C32VENBbl9HKRIGP7lbX3Oei834QP8bCrQtObodz8
	 lo3WP1OhfCKvKCQA83C14dM5NBDR4UUbjIyyDyIupJBVpeGxxqrSHy3pwP35F5Op/dDNd
	 f/r3yb/rzPkPxn8KAo9I4yOwTL6sLTSN8Sr1DLtBs/4SvLxeMOKyCEEAhsELnGdaVEt1P
	 oiqSUtRdYqMNxgKPlA+34YtvlYOt/C0eB3wP/pTIuUrI6THYd+v0Sm/043iK5LSljuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145705;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o51z6zTlwJ++JbX5evmcwWMxYM6gljfCYaUetRVsZMQ=;
	b=Z3NJZWkcGmCCm3IhMOetwmTsLcEDrmTy2PNLk19LXO9fDLicO90V7fX61Hy4bj3nkWib
	 WfTSy+xzHPTPLMFP6Qr8IrxBY9uoVl3vTMk+YgcGn5FagT0l0RPDhIXPewgKORlDqRWvu
	 1LgSxzAVDUZ1tpId5kpfo0mSB6mvug4uqBPMiGqNQNizpcqulEEBbzgA9Knr6a7tf55v7
	 MJBBkFHody8W1o+CEhaB3+/mm93uDmwLnHbj7nA9meWRbRKHlBnJL9XnMul7Cga9+DU6v
	 h4yXnaOItXryzjfk7HkGJPdzWsvxh4gXWMhh0fcORqzWgWyKQnX/4DzluquVAJIHHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=U+jT16f1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cpvpYnWL;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16158606A329
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 17:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16158606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=U+jT16f1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cpvpYnWL
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.stl.internal (Postfix) with ESMTP id 26DC513034F4
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 12:21:43 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 12:21:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796145701; x=1796149301; bh=o51z6zTlwJ
	++JbX5evmcwWMxYM6gljfCYaUetRVsZMQ=; b=U+jT16f10XBx+VXRM8a63D5V5k
	uYpCDquHeXoQUAaleYqcEFG4K2TNRL4wzLkXwY6crOw6MH0lrbUjiiA5dYmvQLL/
	77XXU64cOspvacmwQ26fM8lCtLW4QdCWAR38SbEKKg1BjBI4N+RH8cqCzaat2SKI
	vdmj6P+Cm8iY7PpDaszw6PH40MmRFY14Y1WycINcQ4m3VKUE4244Bh5vrEvR/CkX
	ML3K3VQjMnHNC48mMQm7jJXa14A+sVuR1gMtskCRjMIglQZ0kAdxVk8io6FgwfMc
	iL5KCjwaz2PeOedn0/RURrvJ9Mc0SyIXcwmbsn19wk5w/N6X2RhnPTFQ1nYg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796145701; x=1796149301; bh=o51z6zTlwJ++JbX5evmcwWMxYM6gljfCYaU
	etRVsZMQ=; b=cpvpYnWLyY8E2p95ajQASZXLMi4qUQkDJRvUOkoQXXaWAwD8qnF
	QE/8nbwBQOXV6NMvjnn4nQ31vyRpEPLW31KmR0KHvq7zZ7eWKmNbAV5Tod+00pHH
	G17ATinEQbtMq036yCOx/VHKiPzeJwN14ppoiSmMESYY3pmDnCKF8r3zZ8yR4rjU
	TPMDSXRlDuu12NEBqLQn5YUvzh2S9/aUArQ9LvcN66cO1pC1YjnxYTEqszBsZEeB
	jI+c8IWTgsxP8YlJmSNbISZ0diZu0o6th4O9tZ0WdYgUgD2ZNT/hVKgUvR5Sl/Ur
	ZIClJDXu21bXpFQGWXZ+yCTHIiOa0RdIC8Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796145701; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:dfOvmH7aybseNt+FdJp3MrH1cT8YnkIG9kyG9Amv5na/0Cn
	8tOfO+bIFYyW3GH6U8saUfVT4q9oREDyhqxKnk2aJCBccSI4pfWHKywn12jI5B8L
	UAe1N8jlYq+GdIJljjpXERU3mnn07dAx1Dzum2DalmMeiqSy+oyXf4aP4STu4PGZ
	LRPU8S4POkV4azXx5Czqd0CKYgTpB+W7yWb2XZBkdL8bEJAanrlQy2XJfgFpAdgR
	FvWYNnKQci/Ji2NvqIGcoveQBm9rt55HcBgZfLtKDQeLgCuMU8KTUTCppsXy+lh+
	iyHb5chQQTzpWsVOt3t+DYPaDu+kaaBzl1aN+ZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:NzjOG1SBph2WqIOD7hoKu8V6SYTQilAW14Kuh6NvdFg=:lDwVrjAFSiHhLEJHUbmqcAqNB57Y25YGMRGGO/QttTc=;
X-ME-Sender: <xms:JAIPayXcBaVZm8yZ0E_jRJ_IUG2KZOnzkjrGl4NJKtY1eLQW48-ikw>
    <xme:JAIPa7RFDp13HaHs37CdYRw2fO-fZMUj3NnK_p7ZOqV40QB7vgreZakYImo-X1d_E
    vYDTJZIdiYBiIMweoFlDxphwlPVhg1j9rDN-W0lD9kvnPYWGG7CMvQT>
X-ME-Received: <xmr:JAIPa6RIkYU4pBPYc5iZL18ga2Y2aC01db0O5KxExfVN2tsAx0spC65qcaCwixYQ-5XAFzhKAmZ8nI-R5QfWeYRuiWi-bxUpJbQZid4>
X-ME-Proxy-Cause: dmFkZTGrrgczi7Da6PR/Nvch2X0kngM5yObBd+vvOqOdc/ZNJW295FrUr2myPnXZsutdz7
    DE+aW9ubcCszQz3BRGbwAkW/WbyuyxAYmYyahJDE3oVH/BVESq8d08YErvsAdoLXRTpCjN
    Gv5JZPqcF4h0Nx8+rCnzkeFjgUuLC+hQQItTeTzsrR4T5nOr9QBrHe2fcdmgC1aIMIfu5Q
    9/o6i+aca0cT7hPkXRM6wORTFsimc9wxIHTxvcgD8yF8O+biNdiNZSqnEMKKBQzQNkDND4
    uY4IsXz/qt1cokNuPjEiWV8L8dw1pdGOvTBT6cKRl4cfZ8TvvTtwx3PlSWDakanwg1WeW8
    0pfeI7Bxf1DWkVgObJ/TC3RTKgRckekO06m5PEyLoLA/Xj5OolSvlCvc2+/DEIvsO/M/a6
    kpkjF/pPTSidJ0moyaxkX3omdnOAgfwRvIv53EfhhJvOyXKmkmgKZB9KsU69blPTmYsnEc
    6yoe9CCjGkJ+I8gRku0DwJqlhcBBcdPOmSXTuj6QbUSttlLKvQd9cy+D42FApz0YCesMaF
    eAVay5dnozXTVd+YUCXHgskotCr0yCu9E+fJexpyIN07mNOnQqUcwA22DigEHRJbfj4WM1
    RWEl5HMBEvoWqzNM1i8hytBi38piLnxFQolHaAFKzjZ1YcJiI0AdvEK9TeFQ
X-ME-Proxy: <xmx:JAIPazc5FTN8WYUIrp-0RuiE4EQWJrTWOR6YOONY70sqGkcnbZkFdA>
    <xmx:JAIPawcUnAlCLz3VYie9G2sCfIZWbjBcxmtz6juVyPS2aD4-tJFzgg>
    <xmx:JAIPa3YYZwrgbkiuUG-MCZs_wgd4u7ekFevvRrn_kVy34hynfVVOXg>
    <xmx:JAIPa072EQ69WMm4m76P8R8qyU9_sfP5Exydn1_lKe_aKq_qNjU0Qg>
    <xmx:JQIPa-eBozQWAyf-YDSKhsbkJKh6RznwfXdhOxihzuAb5H_Ly61hgnKY>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 12:21:35 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Yu-Ti Kuo <yuti@eastwillow.dev>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Chuang Zhu <git@chuang.cz>,
	=?UTF-8?q?Stefan=20Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: adc: ina2xx: Fix capture thread delay math
Date: Wed,  2 Dec 2026 01:20:36 +0800
Message-ID: <20261201172037.107305-1-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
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

In ina2xx_capture_thread(), 1000 * sampling_us can evaluate to a
negative 32-bit signed int in two cases.

First, on INA219 with allow_async_readout disabled and both
integration times set to 84 us, SAMPLING_PERIOD() returns 168 us,
so subtracting 200 yields -32.

Second, on INA226/INA236 with both channels at 1100 us and 1024x
averaging, SAMPLING_PERIOD() is (1100 + 1100) * 1024 = 2,252,800 us
(> 2,147,483 us), so 1000 * sampling_us overflows 32-bit signed int.

A negative int sign-extends to u64 in timespec64_add_ns(). That spins
in __iter_div_u64_rem() and advances next far into the future, so
usleep_range() blocks the capture thread and hangs kthread_stop() when
disabling the buffer.

Halve sampling_us when it is 200 us or less (168 -> 84 us) instead of
subtracting 200 or skipping the sleep loop. That keeps existing > 200 us
configurations unchanged while ensuring usleep_range() runs on every
cycle, avoiding a non-yielding busy loop on non-sleeping adapters such
as i2c-gpio (notably on CONFIG_PREEMPT_NONE -stable kernels). Multiply
as (u64)sampling_us * NSEC_PER_USEC to prevent 32-bit overflow.

Fixes: 8ea2a6386951 ("iio: adc: ina2xx: Use a monotonic clock for delay calculation")
Cc: stable@vger.kernel.org
Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
---
Tested on Orange Pi 5 Plus (RK3588), 0 dmesg warnings:
- TI INA219AID at 0x40 (84+84 us):
  - i2c-gpio (~100 kHz, allow_async_readout=0): 567 voluntary context
    switches/s via usleep_range(), stop 1.31 ms (vs 0/s without sleep)
  - i2c-rk3x (400 kHz): ~2040 scans/s (sync), ~2975 scans/s (async),
    stop 0.50 ms
- Emulated INA226 via i2c-stub (1100+1100 us, 1024x = 2,252,800 us):
  - Before: kthread spun, blocked in usleep_range(); kthread_stop() hung
  - After: continuous capture + 3x stop cycles returned in 1.86-3.29 s

 drivers/iio/adc/ina2xx-adc.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index c412f5ed46a1..8ecfa2ab4ad7 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -806,8 +806,12 @@ static int ina2xx_capture_thread(void *data)
 	 * Poll a bit faster than the chip internal Fs, in case
 	 * we wish to sync with the conversion ready flag.
 	 */
-	if (!chip->allow_async_readout)
-		sampling_us -= 200;
+	if (!chip->allow_async_readout) {
+		if (sampling_us > 200)
+			sampling_us -= 200;
+		else
+			sampling_us /= 2;
+	}
 
 	ktime_get_ts64(&next);
 
@@ -840,7 +844,8 @@ static int ina2xx_capture_thread(void *data)
 		 * multiple times, i.e. samples are dropped.
 		 */
 		do {
-			timespec64_add_ns(&next, 1000 * sampling_us);
+			timespec64_add_ns(&next,
+					  (u64)sampling_us * NSEC_PER_USEC);
 			delta = timespec64_sub(next, now);
 			delay_us = div_s64(timespec64_to_ns(&delta), 1000);
 		} while (delay_us <= 0);

base-commit: 2491ffb7ce9661fca8ecd40c74dd3e0e8dcef646
-- 
2.53.0


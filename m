Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626538;
	b=qjzXCYkwt8k7c2Ir2+u0KyEtMNBYzvZpuhG3jQgSaEO6c1XAOkY4wMzdUiQqd5jGqX2J
	 8m8LTizHFed2x/wRf5rEQcqVTh9Vw7wzVzJF9mPY37ujtqPPt8u5tLND7fw2Q0fbNviWK
	 faQK8/VAPN8WDVXWirCEfRUEuRv5c4RhkN8e8kraONAv5vtWkqXHMbTMw7JeesUAqYMvZ
	 t+i42bc215miUf2Faeyv5XtygHdCjlx27UJCBSjek3qaRixEIL6rVD2DrAOUGlRaN6PsC
	 X8PsPTrfV/DmLcja9edNzxToeO+TXeuEuPs3GajI/qbEgM7afmH5ZoCH4bwqcQdzwGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626538;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Qh+MAXwCBzNPklEc53VkKJ4/c2NaXxnn42S+ubQE71I=;
	b=qmGBe7lQC6q4VdVzUZZPuPBOA4OU2i1VE/+6iHP3XcLba+el0JBfgLnmnlPS2erRjQ8Q
	 U4xKs+qvcQEzP/Pw8J+fctJy2Ip2yKCv00ncamIwM7WZ7F6fBh6KXHFwa8GTrPuGn5sO9
	 gpDfgXpsAVlBEBKfu108T54yt4+wDCDplkdmujaNRFtDIqJ/HPSx8JhAs9eOqsZEc7Dcv
	 yB+mPpKb/cEJudlQDRxcOmDA7ah7u+//QdC4fecma1Aa2e14997dl2MvaU2dUP32oSc5n
	 wVrBi1yEZ/q1dIrccW0wTltefgN4U8j8cpIZXqEuInH2ctRONwGuEMs854lg79a7E6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=henneberg-systemdesign.com;
	spf=pass smtp.mailfrom=henneberg-systemdesign.com;
	dkim=pass header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=BOHv7irq;
	arc=none smtp.remote-ip=217.72.192.73
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D392606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 06:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D392606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=BOHv7irq
DKIM2-Signature:  i=1; m=1; t=1796626534;
 mf=PGpoQGhlbm5lYmVyZy1zeXN0ZW1kZXNpZ24uY29tPg==;
 rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
 d=henneberg-systemdesign.com;
 s=s1-ionos:rsa-sha256:QWpSgYP89jnx5R3ktIyZlS2y78hJ
   K/Wgq6jPJ4nmz+O4rZgxQ3Mo2Ntsi+7+QOeugKJ/5ra7QKCaXIhyg0Np92iV5PYDWSRAnuFWSFR
   mOhei4MpqW4qEAS8rNr59idaoQdb/GHjS3BLBpPC1h6P88vFMli1a/yW+DKxFRDwdFGpVXf8oTa
   JvYyHjmhrSCQBEEOln9WSlJknFm9bBZnDE3ws+P0J9VBWS7sEaQchsqGJHIFteWwkeyYCKp9zhg
   DpwhdDAFUbafykDuFq9p1JYbW9c2MnQ7vxPWkG0I2irVqAG0KT1Xmh7vl9hMrNA+qRSR1BJ339P
   pU5cj7DVrEyCWg==;
Message-Instance:  m=1;
 h=sha256:
   17NatMUv/zI9NXU4kUKZj7U5Ilja8X9qbMZKbJUQ0yY=:
   kDOUjsNYo8zcNFbcqDbWOzU+PF3BAEqw61nplyIlhS4=,
  sha512:
   nK0trQZIXb0F0Rge3ntEx5kWKoZ5q8cs47sgvY89MCAar/kly1fcT7lD20gSy8XxZgfyVQhU2jmgLze0+80SlA==:
   ivAlxrRLnd3lD3nmMuCukfkJVOJf9w3E1CTgoqbCYQHkXgTuOwe4jL0uwKOwAf3hE2ujms0g1Q4i7z3UGLuHVg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=henneberg-systemdesign.com; s=s1-ionos; t=1796626525;
	x=1797231325; i=jh@henneberg-systemdesign.com;
	bh=Qh+MAXwCBzNPklEc53VkKJ4/c2NaXxnn42S+ubQE71I=;
	h=X-UI-Sender-Class:From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=BOHv7irq5DDiRoUjf0nFvg/D0OxwpegaMr2+iV65v0rXMRNZbVgv7RzFH0tEJUKz
	 5WZ7j1qN+SV4sVvzmD17ByE6Zhxo/YSctzQhXcIWipyubwotqmPE325TMY6IVjSLY
	 pm8BXH1tzPI8YUESz4+m7U8lOc5quQFMFrsWjfnFNdTxSqgc1RUhr9VJ6g8ggW2+s
	 YGjwujzu0eZS8jpWJt6I6M71LPeFnHY+ZGdJKIqX/riL5eEuEkvywGEjo+DF61chR
	 3J62qcVPp0EqJ7LfTHue250QWwBTKptGhTf12fzfcHkg0tkTG3G4T4rVa4nUpqXA3
	 EsEqkBXTgCvNtbcvNw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue108
 [213.165.67.113]) with ESMTPSA (Nemesis) id 1MOzGc-1xofYW2y20-00Sllh; Mon, 07
 Dec 2026 07:55:24 +0100
From: Jochen Henneberg <jh@henneberg-systemdesign.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Jochen Henneberg <jh@henneberg-systemdesign.com>,
	Andrea Merello <andrea.merello@iit.it>,
	linux-iio@vger.kernel.org
Subject: [PATCH v3] iio: imu: bno055: Fix reset pin operation
Date: Mon,  7 Dec 2026 07:55:21 +0100
Message-ID: <20261207065522.3946-1-jh@henneberg-systemdesign.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:gKURViRH0oPRofh9gz4H0yPyp/qP9sCANJr6H1mCs8GcjGtLKCf
 3XqglJla3XDEPshZRrSlRN7fbWlqdUNBh10j9N+w583k1Q4bHe4l/0dYOrIV71JybLvwYlN
 EtATpnUm/q6L0rvHezIG85eRbMhGoLQPwF3MbMFz3FDUM1ZsnyerIXhJjDOYcDtXFeUx5Yx
 fPs8CGKzUyD3WXFRFSGPQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ltCiuXtoZq8=;LdJB/m1dFwvbND5IYKStqZXEtU0
 XvoauCXfmjh2FDZ3rpaOzIS1RVKXxbbzl5rm0ES+Uk6w7ltGNj4Jdgxy1Q8NQB29lqnZJBco7
 4NVMh2Kwnx16IkWg8z3Z0eEGDL4bCAlpfL8kP3by9bNsPFYiwgbZkWypnSYlJqQFKSoBgr9zp
 tdNseaegeDT0yGOzwbcRzKrrZgBRwmdXM+7EvKMLa7onhxn5OeO9s9D7HJ5SWwifV3hn1xR+z
 I7SsJqdzujv1P08NrD2DipS7f4vKaZ8u8WUGZmUOWKH5U1EMI/mAdorz09nRcZ2gymnlU0ld7
 wW6h9698Jp4OEQXi/ftwxXd2EL+zrcp2ED1368ieK8HkB8VF0k3ucM/BPrbPOTaQfFOAIbUkX
 /bCrp9a5o9GKeddkEKS1w4JsB4DZaYKWMiKt81z1yFGvRKrSPijEnC/rpbVOcQLW8WUfZpkni
 lSB3y/0EUxTl8vo9XHFPhjWL+dJsfRLJ2+f4Wd9Nq/tpYbbWAyMAYczaqII7rwtssK5nY8IJn
 C74B3qjLcrBE6nh1bxRUiegiNA5+dCICp6yZpW9VmFMcyD2f8NIfDpt7RMQ5JzlPVRavC15Ro
 +IHVaLk6WiTv/hArkqF+zbI7PY5zL9fPZmvALYuP8xe7LVT6o+gGzQR2VxEDqSqs1HCCcJtdO
 V+8BY4P/7Jfg9Zz7JTs3+oQgiEtGTw8xJAjM8bc2vKBEQ5S7Fe8kTT9KMR+XL9AhHYGefp31o
 vryGuQnSmklEvRRFT0DuD+znY1uSuw4G1rd2zHTOaq2EBqTZMriSLpTDFK+Nvg3FqP4KZPjWW
 hcCAg8WeBBXjjOcKdcaZhVtYa5QMSsK7bh5InabCv8QtrREfDhSg+Plvn/tyhGNaFy81q12tm
 4YQgg1b9WkSnD7CRTFsDBfzL9H/AVCX7loiq3hJo9GAOXdRKoDAvcPhA5E8a5OUk6y+KQugZm
 OFPt0fWx6WvPSqiRDSnoFyx37n98vNqQcMcj/enk/93JlbEesS9BMT6Jz940xAHyjN5gzRuCf
 e/XT86MRsAE/srKfrS1LrzsO5G/xBpSP4LTPwP4hBmF6n8vMFJxSnMZ+hSFVnt+8jqx1hqqzt
 o57evjBmlVt2TgyvvBNa7+HlJuZaxwBC+4ndj4B7K7lGOQztI/aHuWDamGNLJPG3vRbAwqan0
 xf61iVxZ2ghfYnjSWZC9VTPefgG3SoWIjHiSh/dbVoH8SKsdxy08YLMLaAvYNs89j2GLjvD6c
 Jr4bv5MNkwfFTok70PbBdmAu7CO9L+yqbsaxTl4XsAeTLWUYBlkhBgqwXnsIXLt7bKoxeK8d2
 f7GGWzZ8ykiFi1v/iIzdSvanxREaIwJEA6dVdT5vsEDc9JtVYAbFX6ozEj6pPpOFllMad/60w
 Y4YDVF96e1+YlJZl6nv3UsasFylhZxeDaXpDAv1IthQQMKFjtfUwucBN93rFcb8Gp8ljQPAoR
 v7eaanyfaYZRzix62lwI6l/u0/wYymC3TUuUnvVPg8h/weRTHXZdtaClgPDdFeBksulibuYNZ
 5LQsK6QWdOINyKQ7XEcZ4agrwkmvAq/fDf4/CQynb7Ey2Nqt63xHLV5VE6ztfn3E3v9YFuUJL
 +/aMykdrNZkK/qj9vNOSgpPgSAIQWurNJB4DH56odaKLwgwQRqOJIzzuij69Un63mL4sXyYzN
 XVhZyWcXxSmPZiyR3m+AvKXDQfIwyLoaNeAv1bOgR7YzrLUerOHLHBcZ9vn8CWXBwwCSeQE5Y
 IjoiTYQ5SpYfEMH6+iXd3IITa9iUx+fiJ1nvETFnlDtdxaup5l+kQoE9WJn5a4RQVmUzNubUg
 Kihsk+S+cCqUTqCCzNnumjviIqKyGZxgpFvpnWenlRoqG7Lzf7ntNogrHgeYCoLfE64EFxslR
 9ujJ4BspcrKGDzBlgEVzHlRBEu6yF8aJ0MGaOHDe3i8EXka45992+PqLXpclYMSsxMEWAaHHY
 W//afS7JcEz0An7HeufDi8mSbLFCVdgJe3waoEmxDmzYU8W0frTBbmDxjLKlMElzD51zIydJN
 Q//Nnb9Y1WkR/g76kEcMX1SJAapPEfOR21aWxVkCPyzwmK6NHoqf8l+gKCX6DTJjHQh7S8tuX
 wEBGa75o8/ZbF7ZMoGQuwN0AS6N4cTXbpQ6vB8h3nnTU+jwx+j+mTJ+tuLzUOyO4ak8ieeXmu
 rcsZBX+ts45SfMWyJAKOFS9bgcKFSn9dh93OW3a7eWfmO/yqtz7ahBkOVFTuFIRiKn+GUg+BC
 EBSqJVUK3jdyu5j+m9rU9e2ZLNzwe033uDCMsDj1+UkQKiqh2RcZTJ8dEe150Q33oKHz5TFAR
 phwRcR2UbPdG+lpvkoUzlanqIOpaKW0NYCgX7BDk12661w5U7KGOqcuUNUj4X/BrgA54viO6s
 iPu1Ta+bF3ioCHvPYlQLNSsQot7bGj+rTnA58VeGvjHpJYnlS2KbYiwmdPGuKMwRhpHDHgIyx
 /a9IYKDN3r1EmQDCsHMYMTHicMBxsezxbWaxfGMXAvrbtbx/6lX69ZaetMlFL+w96eNGzAfVd
 MrC6jW+f8GdnlgRKkrk2BijNKEze/MvX16BHhb/mykAv1A5z4FVkvAe45hjDpSjMM6KuQH/Gc
 NplqvVsIJ5/KfLin2ZIhxEWscRYyGRqdw8aU03V2FR9/YCPU0vAGFzbXpSr2WmhT5h0XseQrh
 ngROm1CbV/cQUtf8OQeJ4/QN91jWN7SR4OHelLs+Ff9d4cb0QV42xTi+jvkk7Bwe0W895+w4F
 PTnDkY3TeqjNM7QSgm8Xijt6ZC/+wziyIvwcMEs0gXBjZaHCVfGGgFwJh2sPyBFxXuOFGMGGZ
 artoxvSJqs+0V/jZKpdi+xtmMBPshLLk6W7IkMAWfHWvLLDrNlUlFanCBqRK05aO/K84O/niU
 xbOTa9h2Th8gD0CZFqQ2HWBTYZ5WGNNTb+hmD4JER+WWY0qozCRIej//yXm5/

The reset input is low-active and this is how the dt bindings example
configures it. However, the driver code treats it as high-active
because the gpio functions set the logical state not the physical
state.

Instead of using the gpio the driver now probes for a reset controller
which allows using shared resets. The driver also probes for a reset
gpio if CONFIG_RESET_GPIO is enabled.

Be aware that old devicetree workarounds using active-high
configuration for the reset gpio will not work anymore.

Fixes: 4aefe1c2bd0c ("iio: imu: add Bosch Sensortec BNO055 core driver")
Cc: stable@vger.kernel.org # Requires different solution before 6.9
Signed-off-by: Jochen Henneberg <jh@henneberg-systemdesign.com>
=2D--
Changelog v3:
- Add explanation for switch to controller to commit msg
- Add hint about CONFIG_RESET_GPIO to commit msg
- Correct order of header includes
- Removed unneeded dbg_info messages

Changelog v2:
- Switch from plain reset gpio to reset controller
- Fixed typos in commit message
- Added 'Fixes' tag

drivers/iio/imu/bno055/bno055.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/iio/imu/bno055/bno055.c b/drivers/iio/imu/bno055/bno0=
55.c
index c64c155db4f5..eb9bf7556963 100644
=2D-- a/drivers/iio/imu/bno055/bno055.c
+++ b/drivers/iio/imu/bno055/bno055.c
@@ -20,10 +20,10 @@
 #include <linux/debugfs.h>
 #include <linux/device.h>
 #include <linux/firmware.h>
-#include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/regmap.h>
+#include <linux/reset.h>
 #include <linux/util_macros.h>
=20
 #include <linux/iio/buffer.h>
@@ -208,7 +208,7 @@ struct bno055_priv {
 	int xfer_burst_break_thr;
 	struct mutex lock;
 	u8 uid[BNO055_UID_LEN];
-	struct gpio_desc *reset_gpio;
+	struct reset_control *reset;
 	bool sw_reset;
 	union {
 		IIO_DECLARE_BUFFER_WITH_TS(__le16, chans, BNO055_SCAN_CH_COUNT);
@@ -354,10 +354,10 @@ static int bno055_system_reset(struct bno055_priv *p=
riv)
 {
 	int ret;
=20
-	if (priv->reset_gpio) {
-		gpiod_set_value_cansleep(priv->reset_gpio, 0);
+	if (priv->reset) {
+		reset_control_assert(priv->reset);
 		usleep_range(5000, 10000);
-		gpiod_set_value_cansleep(priv->reset_gpio, 1);
+		reset_control_deassert(priv->reset);
 	} else if (priv->sw_reset) {
 		ret =3D regmap_write(priv->regmap, BNO055_SYS_TRIGGER_REG,
 				   BNO055_SYS_TRIGGER_RST_SYS);
@@ -1603,17 +1603,18 @@ int bno055_probe(struct device *dev, struct regmap=
 *regmap,
 	priv->xfer_burst_break_thr =3D xfer_burst_break_thr;
 	priv->sw_reset =3D sw_reset;
=20
-	priv->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW=
);
-	if (IS_ERR(priv->reset_gpio))
-		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio), "Failed to get res=
et GPIO\n");
+	priv->reset =3D devm_reset_control_get_optional_exclusive(dev, NULL);
+	if (IS_ERR(priv->reset))
+		return dev_err_probe(dev, PTR_ERR(priv->reset),
+				     "Failed to get reset controller\n");
=20
 	priv->clk =3D devm_clk_get_optional_enabled(dev, "clk");
 	if (IS_ERR(priv->clk))
 		return dev_err_probe(dev, PTR_ERR(priv->clk), "Failed to get CLK\n");
=20
-	if (priv->reset_gpio) {
+	if (priv->reset) {
 		usleep_range(5000, 10000);
-		gpiod_set_value_cansleep(priv->reset_gpio, 1);
+		reset_control_deassert(priv->reset);
 		usleep_range(650000, 750000);
 	} else if (!sw_reset) {
 		dev_warn(dev, "No usable reset method; IMU may be unreliable\n");
@@ -1633,7 +1634,7 @@ int bno055_probe(struct device *dev, struct regmap *=
regmap,
 	 * we don't write to unknown chips), so we perform SW reset only after
 	 * chip magic ID check
 	 */
-	if (!priv->reset_gpio) {
+	if (!priv->reset) {
 		ret =3D bno055_system_reset(priv);
 		if (ret)
 			return ret;
=2D-=20
2.56.1


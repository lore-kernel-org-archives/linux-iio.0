Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.88.81.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646655;
	b=oMrgjFJaMjolyjexUO/+JWg4m0hlM3Sa/Ftz1EEeLrtjWdmQ2H56rV4vyqXJLzFTIj81
	 rvzjcifemvYCSfiBOq9FsFJy0ogY4dD5Tv5vc9vYDDoCFeEilunEuUb3cwNmmjN5jF/9t
	 LZibGMtFs2kNBbqu0ECLXvwFeKmkpQ/9SxVHQJAkZq2oA0rgAMDzcaq86T75vED1Oc+md
	 dNmJ066iHvVAgPQI691XA22TfcJPukzIXacZZc6B/RVP0QoATbZUE+MvVmh02p8howS9x
	 PcCPy4e4v9gQnmdzY/Fqii6U5rFsYrMEw26E/mYRRQRo77jLdR5mA2n6NgL6/u8Ebvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646655;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=0YCWp6b2cUfq0jNDiUS2byZCX1KNJMilcVlr+kxZjCA=;
	b=nZQS0S3TeBGA2kfD72BHdjWCYi9+E8M8f1s4oZLq+W7cJ3cgLBBpAgmYQw8iQ5Mxi5o9
	 495LN3i9R6gZsuq3E697MuNJEf73dZW6bS8ltEEZpF2/AwJKudrnQK36fYZLO+YbnzAxy
	 qyTwcpbT+J/RJZPpfy0oB+wEhvySiP4hlw4K/o6kOErrjUQ7O6vhsSDiuOPweQvx2MSni
	 +EBLOo4WYP/tBgwF3CptMmcLq9cYn8ayUpGmT9Ze3W+m9Z3DL552nKHJTeR7yppXIuoAh
	 Tjx7VihFKu4sg8KsKZYvXL75GDlSXbE3EYIKFB5Qt/WhzbQuKrRuxDmzAH3fdi5OGtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CNcxMs+h;
	arc=none smtp.remote-ip=47.88.81.197
Received: from mail-m81197.netease.com (mail-m81197.netease.com [47.88.81.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C6C606A334;
	Mon,  7 Dec 2026 12:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C6C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CNcxMs+h
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7002b54b5;
	Mon, 7 Dec 2026 20:30:43 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v6 3/5] pwm: rockchip: Add support for PWMv4
Date: Mon,  7 Dec 2026 20:30:24 +0800
Message-Id: <20261207123026.2491912-4-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207123026.2491912-1-damon.ding@rock-chips.com>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2507c278a03a8kunmc4eca8ca24fdea
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTx4ZVhpOHRgaS05LTE9MSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=CNcxMs+h/+6+gVNvpwkSUi3KpStlihrZ7fVnLFNNSMuaihHc6NE5Ln+YTULRvYMI89wq/lM+sIYtsV1kHToL3nvFY8vM9my+YXYg0IpsAX0GrDdoDtfTMBLABNsTsXAPzLPVshZl7pSO14U27DXHCyZLPF5xpJdfeM5DLwpr2IU=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=0YCWp6b2cUfq0jNDiUS2byZCX1KNJMilcVlr+kxZjCA=;
	h=date:mime-version:subject:message-id:from;

From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

The Rockchip RK3576 brings with it a new PWM IP, in downstream code
referred to as "v4". This new IP is different enough from the previous
Rockchip IP that it warrants its own set of driver data.

Merge its support into the existing pwm-rockchip driver. The PWMv4
generation function is described by a child device with the
"rockchip,rk3576-pwm-output" compatible and is driven through the PWM
core's waveform API. The shared regmap and clocks are obtained from the
PWMv4 core device.

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v6:
- Merge the PWMv4 support into the existing pwm-rockchip driver instead
  of adding a separate pwm-rockchip-v4 driver.
- Drive PWMv4 through the waveform API, keeping the legacy revisions on
  their apply/get_state callbacks and selecting the ops per compatible.
- Bind to the "rockchip,rk3576-pwm-output" function child and use the
  parent's regmap and clocks instead of mapping registers directly.
- Drop the manual pclk enable/disable around register accesses; the
  parent's regmap gates pclk for each access.
- Remove the PWMv4 debug prints and include the shared
  rockchip-pwm-v4.h header.
- Rename the ns-to-ticks helper, clamp duty to the period, and enforce
  the period/duty/offset constraints.
- Enable the functional clock and take the rate lock before writing the
  registers, and disable the clock after the writes.
- Wait one full PWM period before disabling the functional clock, so the
  output settles at the inactive polarity (as done downstream).
- Latch the parameter registers with the CTRL_UPDATE strobe before
  setting PWM_EN/PWM_CLK_EN.
---
 drivers/pwm/pwm-rockchip.c | 321 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 318 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
index 050ca8aad0ca..89057b5c3bb7 100644
--- a/drivers/pwm/pwm-rockchip.c
+++ b/drivers/pwm/pwm-rockchip.c
@@ -7,14 +7,17 @@
  */
 
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/limits.h>
 #include <linux/math64.h>
+#include <linux/mfd/rockchip-pwm-v4.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/pwm.h>
+#include <linux/regmap.h>
 #include <linux/time.h>
 
 #define PWM_CTRL_TIMER_EN	(1 << 0)
@@ -36,6 +39,9 @@ struct rockchip_pwm_chip {
 	struct clk *pclk;
 	const struct rockchip_pwm_data *data;
 	void __iomem *base;
+	/* Only used on PWMv4 and later */
+	struct rockchip_pwm_v4 *v4;
+	bool rate_exclusive;
 };
 
 struct rockchip_pwm_regs {
@@ -51,6 +57,14 @@ struct rockchip_pwm_data {
 	bool supports_polarity;
 	bool supports_lock;
 	u32 enable_conf;
+	const struct pwm_ops *ops;
+};
+
+struct __packed rockchip_pwm_v4_wf {
+	u32 period;
+	u32 duty;
+	u32 offset;
+	unsigned long rate;
 };
 
 static inline struct rockchip_pwm_chip *to_rockchip_pwm_chip(struct pwm_chip *chip)
@@ -236,6 +250,235 @@ static const struct pwm_ops rockchip_pwm_ops = {
 	.apply = rockchip_pwm_apply,
 };
 
+/**
+ * rockchip_pwm_v4_ns_to_ticks - convert nanoseconds to hardware ticks
+ * @rate: clock rate of the PWM clock, as per clk_get_rate
+ *        Assumed to be <= 1GHz for overflow considerations
+ * @in_val: parameter in nanoseconds to convert
+ *
+ * Returns the rounded value, saturating at U32_MAX if too large
+ */
+static u32 rockchip_pwm_v4_ns_to_ticks(unsigned long rate, u64 in_val)
+{
+	u64 tmp;
+
+	tmp = mul_u64_u64_div_u64(rate, in_val, NSEC_PER_SEC);
+	if (tmp > U32_MAX)
+		tmp = U32_MAX;
+
+	return tmp;
+}
+
+/**
+ * rockchip_pwm_v4_round_params - convert PWM parameters to hardware
+ * @rate: PWM clock rate to do the calculations at
+ * @wf: pointer to the generic &struct pwm_waveform input parameters
+ * @wfhw: pointer to the hardware-specific &struct rockchip_pwm_v4_wf output
+ *        parameters that the results will be stored in
+ *
+ * Convert nanosecond-based duty/period/offset parameters to the PWM hardware's
+ * native rounded representation in number of cycles at clock rate @rate.
+ * Should any of the input parameters be out of range for the hardware, the
+ * corresponding output parameter is the maximum permissible value for said
+ * parameter with considerations to the others.
+ */
+static void rockchip_pwm_v4_round_params(unsigned long rate, const struct pwm_waveform *wf,
+					 struct rockchip_pwm_v4_wf *wfhw)
+{
+	wfhw->period = rockchip_pwm_v4_ns_to_ticks(rate, wf->period_length_ns);
+
+	wfhw->duty = rockchip_pwm_v4_ns_to_ticks(rate, wf->duty_length_ns);
+	if (wfhw->duty > wfhw->period)
+		wfhw->duty = wfhw->period;
+
+	wfhw->offset = rockchip_pwm_v4_ns_to_ticks(rate, wf->duty_offset_ns);
+	if (wfhw->offset > wfhw->period - wfhw->duty)
+		wfhw->offset = wfhw->period - wfhw->duty;
+}
+
+static int rockchip_pwm_v4_round_wf_tohw(struct pwm_chip *chip, struct pwm_device *pwm,
+					 const struct pwm_waveform *wf, void *_wfhw)
+{
+	struct rockchip_pwm_chip *pc = to_rockchip_pwm_chip(chip);
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	struct rockchip_pwm_v4_wf *wfhw = _wfhw;
+	unsigned long rate;
+
+	rate = clk_get_rate(v4->core);
+
+	/*
+	 * It's unlikely this code path is ever taken, as current hardware does
+	 * not expose a clock that comes anywhere close to 1GHz. However, in
+	 * order to avoid even a theoretical overflow in parameter rounding,
+	 * error out if this ever happens to be the case.
+	 */
+	if (rate > NSEC_PER_SEC)
+		return -ERANGE;
+
+	rockchip_pwm_v4_round_params(rate, wf, wfhw);
+
+	if (wf->period_length_ns > 0)
+		wfhw->rate = rate;
+	else
+		wfhw->rate = 0;
+
+	return 0;
+}
+
+static int rockchip_pwm_v4_round_wf_fromhw(struct pwm_chip *chip, struct pwm_device *pwm,
+					   const void *_wfhw, struct pwm_waveform *wf)
+{
+	const struct rockchip_pwm_v4_wf *wfhw = _wfhw;
+	unsigned long rate = wfhw->rate;
+
+	if (rate) {
+		wf->period_length_ns = DIV_ROUND_UP((u64)wfhw->period * NSEC_PER_SEC, rate);
+		wf->duty_length_ns = DIV_ROUND_UP((u64)wfhw->duty * NSEC_PER_SEC, rate);
+		wf->duty_offset_ns = DIV_ROUND_UP((u64)wfhw->offset * NSEC_PER_SEC, rate);
+	} else {
+		wf->period_length_ns = 0;
+		wf->duty_length_ns = 0;
+		wf->duty_offset_ns = 0;
+	}
+
+	return 0;
+}
+
+static int rockchip_pwm_v4_read_wf(struct pwm_chip *chip, struct pwm_device *pwm,
+				   void *_wfhw)
+{
+	struct rockchip_pwm_chip *pc = to_rockchip_pwm_chip(chip);
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	struct rockchip_pwm_v4_wf *wfhw = _wfhw;
+	u32 val;
+	int ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_PERIOD, &wfhw->period);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_DUTY, &wfhw->duty);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_OFFSET, &wfhw->offset);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_ENABLE, &val);
+	if (ret)
+		return ret;
+
+	if (rockchip_pwm_v4_is_enabled(val))
+		wfhw->rate = clk_get_rate(v4->core);
+	else
+		wfhw->rate = 0;
+
+	return 0;
+}
+
+static int rockchip_pwm_v4_write_wf(struct pwm_chip *chip, struct pwm_device *pwm,
+				    const void *_wfhw)
+{
+	struct rockchip_pwm_chip *pc = to_rockchip_pwm_chip(chip);
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	const struct rockchip_pwm_v4_wf *wfhw = _wfhw;
+	unsigned long delay_us = 0;
+	unsigned long rate;
+	bool was_enabled;
+	u32 period;
+	u32 enable;
+	int ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_ENABLE, &enable);
+	if (ret)
+		return ret;
+
+	was_enabled = rockchip_pwm_v4_is_enabled(enable);
+
+	if (wfhw->rate && !was_enabled) {
+		ret = clk_enable(v4->core);
+		if (ret)
+			return ret;
+
+		ret = clk_set_rate_exclusive(v4->core, wfhw->rate);
+		if (ret) {
+			clk_disable(v4->core);
+			return ret;
+		}
+
+		pc->rate_exclusive = true;
+	}
+
+	if (wfhw->rate)
+		enable = FIELD_PREP_WM16(PWMV4_EN_BOTH_MASK, PWMV4_EN_BOTH_MASK);
+	else
+		enable = FIELD_PREP_WM16(PWMV4_EN_BOTH_MASK, 0);
+
+	if (wfhw->rate) {
+		regmap_write(v4->map, PWMV4_REG_PERIOD, wfhw->period);
+		regmap_write(v4->map, PWMV4_REG_DUTY, wfhw->duty);
+		regmap_write(v4->map, PWMV4_REG_OFFSET, wfhw->offset);
+	}
+	regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CONT_FLAGS);
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_CTRL_UPDATE_EN);
+	regmap_write(v4->map, PWMV4_REG_ENABLE, enable);
+
+	if (!wfhw->rate && was_enabled) {
+		ret = regmap_read(v4->map, PWMV4_REG_PERIOD, &period);
+		if (ret)
+			return ret;
+
+		rate = clk_get_rate(v4->core);
+		if (period && rate)
+			delay_us = DIV_ROUND_UP_ULL((u64)period * NSEC_PER_SEC,
+						    (u64)rate * NSEC_PER_USEC);
+
+		/*
+		 * In continuous mode, disabling only takes effect at the end
+		 * of the current period. Wait for it before gating the clock,
+		 * so the output settles at the configured inactive polarity.
+		 */
+		if (delay_us)
+			fsleep(delay_us);
+
+		clk_rate_exclusive_put(v4->core);
+		clk_disable(v4->core);
+		pc->rate_exclusive = false;
+	}
+
+	return 0;
+}
+
+static const struct pwm_ops rockchip_pwm_v4_ops = {
+	.sizeof_wfhw = sizeof(struct rockchip_pwm_v4_wf),
+	.round_waveform_tohw = rockchip_pwm_v4_round_wf_tohw,
+	.round_waveform_fromhw = rockchip_pwm_v4_round_wf_fromhw,
+	.read_waveform = rockchip_pwm_v4_read_wf,
+	.write_waveform = rockchip_pwm_v4_write_wf,
+};
+
+static int rockchip_pwm_v4_on_and_continuous(struct rockchip_pwm_chip *pc, bool *running)
+{
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	u32 enable;
+	u32 ctrl;
+	int ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_ENABLE, &enable);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_CTRL, &ctrl);
+	if (ret)
+		return ret;
+
+	*running = rockchip_pwm_v4_is_enabled(enable) &&
+		   (ctrl & PWMV4_MODE_MASK) == PWMV4_MODE_CONT;
+
+	return 0;
+}
+
 static const struct rockchip_pwm_data pwm_data_v1 = {
 	.regs = {
 		.duty = 0x04,
@@ -247,6 +490,7 @@ static const struct rockchip_pwm_data pwm_data_v1 = {
 	.supports_polarity = false,
 	.supports_lock = false,
 	.enable_conf = PWM_CTRL_OUTPUT_EN | PWM_CTRL_TIMER_EN,
+	.ops = &rockchip_pwm_ops,
 };
 
 static const struct rockchip_pwm_data pwm_data_v2 = {
@@ -261,6 +505,7 @@ static const struct rockchip_pwm_data pwm_data_v2 = {
 	.supports_lock = false,
 	.enable_conf = PWM_OUTPUT_LEFT | PWM_LP_DISABLE | PWM_ENABLE |
 		       PWM_CONTINUOUS,
+	.ops = &rockchip_pwm_ops,
 };
 
 static const struct rockchip_pwm_data pwm_data_vop = {
@@ -275,6 +520,7 @@ static const struct rockchip_pwm_data pwm_data_vop = {
 	.supports_lock = false,
 	.enable_conf = PWM_OUTPUT_LEFT | PWM_LP_DISABLE | PWM_ENABLE |
 		       PWM_CONTINUOUS,
+	.ops = &rockchip_pwm_ops,
 };
 
 static const struct rockchip_pwm_data pwm_data_v3 = {
@@ -289,6 +535,11 @@ static const struct rockchip_pwm_data pwm_data_v3 = {
 	.supports_lock = true,
 	.enable_conf = PWM_OUTPUT_LEFT | PWM_LP_DISABLE | PWM_ENABLE |
 		       PWM_CONTINUOUS,
+	.ops = &rockchip_pwm_ops,
+};
+
+static const struct rockchip_pwm_data pwm_data_v4 = {
+	.ops = &rockchip_pwm_v4_ops,
 };
 
 static const struct of_device_id rockchip_pwm_dt_ids[] = {
@@ -296,10 +547,59 @@ static const struct of_device_id rockchip_pwm_dt_ids[] = {
 	{ .compatible = "rockchip,rk3288-pwm", .data = &pwm_data_v2 },
 	{ .compatible = "rockchip,vop-pwm", .data = &pwm_data_vop },
 	{ .compatible = "rockchip,rk3328-pwm", .data = &pwm_data_v3 },
+	{ .compatible = "rockchip,rk3576-pwm-output", .data = &pwm_data_v4 },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, rockchip_pwm_dt_ids);
 
+static int rockchip_pwm_probe_v4(struct platform_device *pdev,
+				 struct pwm_chip *chip)
+{
+	struct rockchip_pwm_chip *pc = to_rockchip_pwm_chip(chip);
+	struct rockchip_pwm_v4 *v4 = rockchip_pwm_v4_from_dev(&pdev->dev);
+	struct device *dev = &pdev->dev;
+	bool running;
+	int ret;
+
+	if (!v4)
+		return dev_err_probe(dev, -ENODEV, "missing parent PWMv4 core data\n");
+
+	pc->v4 = v4;
+
+	ret = rockchip_pwm_v4_on_and_continuous(pc, &running);
+	if (ret)
+		return ret;
+
+	if (running) {
+		ret = clk_enable(v4->core);
+		if (ret)
+			return ret;
+
+		ret = clk_rate_exclusive_get(v4->core);
+		if (ret) {
+			clk_disable(v4->core);
+			return ret;
+		}
+
+		pc->rate_exclusive = true;
+	}
+
+	platform_set_drvdata(pdev, chip);
+
+	ret = pwmchip_add(chip);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "pwmchip_add() failed\n");
+		if (pc->rate_exclusive) {
+			clk_rate_exclusive_put(v4->core);
+			clk_disable(v4->core);
+			pc->rate_exclusive = false;
+		}
+		return ret;
+	}
+
+	return 0;
+}
+
 static int rockchip_pwm_probe(struct platform_device *pdev)
 {
 	struct pwm_chip *chip;
@@ -313,6 +613,14 @@ static int rockchip_pwm_probe(struct platform_device *pdev)
 		return PTR_ERR(chip);
 	pc = to_rockchip_pwm_chip(chip);
 
+	pc->data = device_get_match_data(&pdev->dev);
+	if (!pc->data)
+		return -ENODEV;
+	chip->ops = pc->data->ops;
+
+	if (chip->ops == &rockchip_pwm_v4_ops)
+		return rockchip_pwm_probe_v4(pdev, chip);
+
 	pc->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pc->base))
 		return PTR_ERR(pc->base);
@@ -347,9 +655,6 @@ static int rockchip_pwm_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, chip);
 
-	pc->data = device_get_match_data(&pdev->dev);
-	chip->ops = &rockchip_pwm_ops;
-
 	enable_conf = pc->data->enable_conf;
 	ctrl = readl_relaxed(pc->base + pc->data->regs.ctrl);
 	enabled = (ctrl & enable_conf) == enable_conf;
@@ -383,6 +688,16 @@ static void rockchip_pwm_remove(struct platform_device *pdev)
 
 	pwmchip_remove(chip);
 
+	if (chip->ops == &rockchip_pwm_v4_ops) {
+		if (pc->rate_exclusive) {
+			clk_rate_exclusive_put(pc->v4->core);
+			clk_disable(pc->v4->core);
+			pc->rate_exclusive = false;
+		}
+
+		return;
+	}
+
 	clk_unprepare(pc->pclk);
 	clk_unprepare(pc->clk);
 }
-- 
2.34.1


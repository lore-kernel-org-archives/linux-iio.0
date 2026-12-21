Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.195.17.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845688;
	b=VoC4ya6Q+EdgwsbSm9sWfmW7jXWpH6hu89v5LpdVe3wMYJSu1ViLL/7GyENz1yIARYQL
	 yCbNGulTTwduAVTQdjFqljWZw4wyG4KGaBeqvspMuqGIJFlcRF67tCnPghbIw8t0Rx/oS
	 jH8pAw+riiq7sB+FNQS47+p4oHcTSMHdU7txISIqZdGdUpn5Uzij1k1QRsAeeE80JZfKq
	 8DLQk3WrXQXF7BOUZzmZMt2kGz+RBYpXRFd5FCdMjWiYFOFjDIguWAu6+tKD9iTmdZKZO
	 Ed0h+B320mae9rK3YNKoZWMeYePrgkTImZGRvFo9MuI7xl8kp1rw8JlFYSdG69aYX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845688;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=OScp+ef7dh+ptPSgt5re63cR3Cf4D5hWDXBMlof+Taw=;
	b=vVHHSVHpd4kjqSPkV7TLFXQ+XMz4QBdf/PthlCoUOIYmQ3+XkQ6eVr8MjxjE+/U1oq/Y
	 uiqqe4HA1v0KL+ToB8/gWkIRPA8PTyHIiXsaPEqOnZyguWrd7ZbZr/+cRZxxT0I7jMLWD
	 HJASbXrP/4la3M35p756TELJfJ2qlznCV0FfOLIvt/gt95HsikFb5VH9WjnfbRyC8D1sH
	 vL5+hMT8CiY9oFLdnSbXXaOZdEGdB5m6Fp87JxmKwPneFvIOqn5MWNVMOD/5LM+2BBV5B
	 dMMpVPoUmtNSfMhlRn0kgLW3Z1JPnP3l4L8otIr0effO0WbXeK2RQATTrucsJej6nbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=BFnTWn7Z;
	arc=none smtp.remote-ip=45.195.17.232
Received: from mail-m17232.xmail.ntesmail.com (mail-m17232.xmail.ntesmail.com [45.195.17.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B041606A332;
	Mon, 21 Dec 2026 09:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B041606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=BFnTWn7Z
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71ad9b708;
	Mon, 21 Dec 2026 17:34:36 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Amin Gattout <amin.gattout@gmail.com>,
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
Subject: [PATCH v10 3/5] pwm: rockchip: Add support for PWMv4
Date: Mon, 21 Dec 2026 17:34:22 +0800
Message-Id: <20261221093424.3662272-4-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221093424.3662272-1-damon.ding@rock-chips.com>
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa297f3effa03a8kunm444ef2902041df
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGUhDTFYZHk5OS0gZQh
	oeTUxWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=BFnTWn7ZwhAYPl46Z1kBKugxpLMInWOrt8XFWXllY938Ou2uAfduSKoACP9jV2DU+6EMp5Ve14pHKveDn1pfKRG4hYn4G2R8YVPzgvUQPNJYRYjYiWeiRQcIuOEfAw/j1nh/46Zdk+vCFtDxO8aw2E5+TW5As3/vsdoaH0VaaLg=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=OScp+ef7dh+ptPSgt5re63cR3Cf4D5hWDXBMlof+Taw=;
	h=date:mime-version:subject:message-id:from;

The Rockchip RK3576 brings with it a new PWM IP, in downstream code
referred to as "v4". This new IP is different enough from the previous
Rockchip IP that it warrants its own set of driver data.

Merge its support into the existing pwm-rockchip driver. The PWMv4
generation function is driven through the PWM core's waveform API. The
shared regmap and clocks are obtained from the PWMv4 core device.

Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v10:
- Lock the clock rate with clk_rate_exclusive_get() and verify it
  matches the rate used for rounding before writing. (Sashiko)

Changes in v9:
- Release the exclusive rate in rockchip_pwm_v4_write_wf() even if the
  hardware reports the channel as disabled. (Sashiko)
- Only report a waveform in rockchip_pwm_v4_read_wf() when CTRL equals
  the flags written by this driver. (Sashiko)
- Fix an OF node reference leak with
  platform_device_set_of_node_from_dev(). (Sashiko)
- Move the enabled check into a rockchip_pwm_v4_is_enabled() helper
  that also requires CTRL to match the continuous-mode flags, and use
  it in read_wf(), write_wf() and probe_v4().

Changes in v8:
- Inherit the parent OF node before registering the PWM chip, so device
  tree consumers can resolve the provider. (Sashiko)
- Round sub-tick periods up to the smallest representable period and
  report the rounding to the PWM core. (Sashiko)
- Cap the disable settle wait at 100 ms, so a very low frequency cannot
  stall the PWM subsystem, and avoid truncating the delay on 32-bit
  builds. (Sashiko)
- Only report the channel as enabled in continuous mode from
  read_waveform(), and clamp the read back period/duty/offset values to
  a valid waveform. (Sashiko)
- Add the COMMON_CLK dependency, as the driver uses the exclusive rate
  API. (Sashiko)

Changes in v7:
- Bind to the "rockchip-pwm-v4-output" MFD cell instead of an OF
  compatible, following the single-node binding rework. (Conor)
- Select REGMAP, as the driver uses the regmap API. (Sashiko)
- Zero the duty offset when the duty rounds to zero, avoiding offset
  equal to period. (Sashiko)
- Use DIV64_U64_ROUND_UP() for the unit conversions and the disable
  delay, as DIV_ROUND_UP_ULL() truncates its divisor to 32 bits.
  (Sashiko)
- Keep the clock and rate-exclusivity accounting balanced via
  pc->rate_exclusive when firmware left the channel enabled in another
  mode. (Sashiko)
- Compute the disable delay before updating the registers. (Sashiko)
- Read the registers into locals before storing them into the packed
  waveform struct. (Sashiko)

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
 drivers/pwm/Kconfig        |   2 +
 drivers/pwm/pwm-rockchip.c | 376 ++++++++++++++++++++++++++++++++++++-
 2 files changed, 375 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
index 729776086879..2d4fbd47b291 100644
--- a/drivers/pwm/Kconfig
+++ b/drivers/pwm/Kconfig
@@ -633,6 +633,8 @@ config PWM_ROCKCHIP
 	tristate "Rockchip PWM support"
 	depends on ARCH_ROCKCHIP || COMPILE_TEST
 	depends on HAS_IOMEM
+	depends on COMMON_CLK
+	select REGMAP
 	help
 	  Generic PWM framework driver for the PWM controller found on
 	  Rockchip SoCs.
diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
index 050ca8aad0ca..e9a0ed232893 100644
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
@@ -236,6 +250,276 @@ static const struct pwm_ops rockchip_pwm_ops = {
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
+	if (!wfhw->duty)
+		wfhw->offset = 0;
+	else if (wfhw->offset > wfhw->period - wfhw->duty)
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
+	int ret = 0;
+
+	if (wf->period_length_ns > 0) {
+		rate = clk_get_rate(v4->core);
+
+		/*
+		 * It's unlikely this code path is ever taken, as current
+		 * hardware does not expose a clock that comes anywhere close
+		 * to 1GHz. However, in order to avoid even a theoretical
+		 * overflow in parameter rounding, error out if this ever
+		 * happens to be the case.
+		 */
+		if (!rate || rate > NSEC_PER_SEC)
+			return -EINVAL;
+
+		rockchip_pwm_v4_round_params(rate, wf, wfhw);
+
+		wfhw->rate = rate;
+
+		/*
+		 * Periods shorter than a single clock cycle are rounded up to
+		 * the smallest representable period; report the rounding to
+		 * the PWM core.
+		 */
+		if (!wfhw->period) {
+			wfhw->period = 1;
+			wfhw->duty = 0;
+			wfhw->offset = 0;
+			ret = 1;
+		}
+	} else {
+		wfhw->period = 0;
+		wfhw->duty = 0;
+		wfhw->offset = 0;
+		wfhw->rate = 0;
+	}
+
+	return ret;
+}
+
+static int rockchip_pwm_v4_round_wf_fromhw(struct pwm_chip *chip, struct pwm_device *pwm,
+					   const void *_wfhw, struct pwm_waveform *wf)
+{
+	const struct rockchip_pwm_v4_wf *wfhw = _wfhw;
+	unsigned long rate = wfhw->rate;
+
+	if (rate) {
+		wf->period_length_ns = DIV64_U64_ROUND_UP((u64)wfhw->period * NSEC_PER_SEC, rate);
+		wf->duty_length_ns = DIV64_U64_ROUND_UP((u64)wfhw->duty * NSEC_PER_SEC, rate);
+		wf->duty_offset_ns = DIV64_U64_ROUND_UP((u64)wfhw->offset * NSEC_PER_SEC, rate);
+	} else {
+		wf->period_length_ns = 0;
+		wf->duty_length_ns = 0;
+		wf->duty_offset_ns = 0;
+	}
+
+	return 0;
+}
+
+static int rockchip_pwm_v4_is_enabled(struct rockchip_pwm_chip *pc, bool *enabled)
+{
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	u32 val;
+	u32 ctrl;
+	int ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_ENABLE, &val);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_CTRL, &ctrl);
+	if (ret)
+		return ret;
+
+	*enabled = (val & PWMV4_EN_BOTH_MASK) == PWMV4_EN_BOTH_MASK &&
+		   (ctrl & PWMV4_CTRL_COM_MASK) == PWMV4_CTRL_CONT_CONF;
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
+	bool enabled;
+	u32 val;
+	int ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_PERIOD, &val);
+	if (ret)
+		return ret;
+	wfhw->period = val;
+
+	ret = regmap_read(v4->map, PWMV4_REG_DUTY, &val);
+	if (ret)
+		return ret;
+	wfhw->duty = val;
+
+	ret = regmap_read(v4->map, PWMV4_REG_OFFSET, &val);
+	if (ret)
+		return ret;
+	wfhw->offset = val;
+
+	ret = rockchip_pwm_v4_is_enabled(pc, &enabled);
+	if (ret)
+		return ret;
+
+	if (enabled) {
+		if (wfhw->duty > wfhw->period)
+			wfhw->duty = wfhw->period;
+		if (!wfhw->duty)
+			wfhw->offset = 0;
+		else if (wfhw->offset > wfhw->period - wfhw->duty)
+			wfhw->offset = wfhw->period - wfhw->duty;
+
+		wfhw->rate = clk_get_rate(v4->core);
+	} else {
+		wfhw->rate = 0;
+	}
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
+	u64 delay_us = 0;
+	unsigned long rate;
+	bool was_enabled;
+	u32 period;
+	u32 enable;
+	int ret;
+
+	ret = rockchip_pwm_v4_is_enabled(pc, &was_enabled);
+	if (ret)
+		return ret;
+
+	if (!wfhw->rate && was_enabled) {
+		ret = regmap_read(v4->map, PWMV4_REG_PERIOD, &period);
+		if (ret)
+			return ret;
+
+		rate = clk_get_rate(v4->core);
+		if (period && rate)
+			delay_us = DIV64_U64_ROUND_UP((u64)period * USEC_PER_SEC, rate);
+	}
+
+	if (wfhw->rate && !pc->rate_exclusive) {
+		ret = clk_rate_exclusive_get(v4->core);
+		if (ret)
+			return ret;
+
+		if (clk_get_rate(v4->core) != wfhw->rate) {
+			clk_rate_exclusive_put(v4->core);
+			return -EAGAIN;
+		}
+
+		ret = clk_enable(v4->core);
+		if (ret) {
+			clk_rate_exclusive_put(v4->core);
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
+		/*
+		 * In continuous mode, disabling only takes effect at the end
+		 * of the current period. Wait for it before gating the clock,
+		 * so the output settles at the configured inactive polarity.
+		 * Cap the wait so a very low frequency cannot stall the PWM
+		 * subsystem for minutes.
+		 */
+		delay_us = min(delay_us, 100000ULL);
+		if (delay_us)
+			fsleep(delay_us);
+	}
+
+	if (!wfhw->rate && pc->rate_exclusive) {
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
 static const struct rockchip_pwm_data pwm_data_v1 = {
 	.regs = {
 		.duty = 0x04,
@@ -247,6 +531,7 @@ static const struct rockchip_pwm_data pwm_data_v1 = {
 	.supports_polarity = false,
 	.supports_lock = false,
 	.enable_conf = PWM_CTRL_OUTPUT_EN | PWM_CTRL_TIMER_EN,
+	.ops = &rockchip_pwm_ops,
 };
 
 static const struct rockchip_pwm_data pwm_data_v2 = {
@@ -261,6 +546,7 @@ static const struct rockchip_pwm_data pwm_data_v2 = {
 	.supports_lock = false,
 	.enable_conf = PWM_OUTPUT_LEFT | PWM_LP_DISABLE | PWM_ENABLE |
 		       PWM_CONTINUOUS,
+	.ops = &rockchip_pwm_ops,
 };
 
 static const struct rockchip_pwm_data pwm_data_vop = {
@@ -275,6 +561,7 @@ static const struct rockchip_pwm_data pwm_data_vop = {
 	.supports_lock = false,
 	.enable_conf = PWM_OUTPUT_LEFT | PWM_LP_DISABLE | PWM_ENABLE |
 		       PWM_CONTINUOUS,
+	.ops = &rockchip_pwm_ops,
 };
 
 static const struct rockchip_pwm_data pwm_data_v3 = {
@@ -289,6 +576,11 @@ static const struct rockchip_pwm_data pwm_data_v3 = {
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
@@ -300,10 +592,67 @@ static const struct of_device_id rockchip_pwm_dt_ids[] = {
 };
 MODULE_DEVICE_TABLE(of, rockchip_pwm_dt_ids);
 
+static const struct platform_device_id rockchip_pwm_driver_ids[] = {
+	{ .name = "rockchip-pwm-v4-output", .driver_data = (kernel_ulong_t)&pwm_data_v4 },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(platform, rockchip_pwm_driver_ids);
+
+static int rockchip_pwm_probe_v4(struct platform_device *pdev,
+				 struct pwm_chip *chip)
+{
+	struct rockchip_pwm_chip *pc = to_rockchip_pwm_chip(chip);
+	struct rockchip_pwm_v4 *v4 = dev_get_drvdata(pdev->dev.parent);
+	struct device *dev = &pdev->dev;
+	bool enabled;
+	int ret;
+
+	if (!v4)
+		return dev_err_probe(dev, -ENODEV, "missing parent PWMv4 core data\n");
+
+	pc->v4 = v4;
+
+	ret = rockchip_pwm_v4_is_enabled(pc, &enabled);
+	if (ret)
+		return ret;
+
+	if (enabled) {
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
+	platform_device_set_of_node_from_dev(pdev, dev->parent);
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
 	struct rockchip_pwm_chip *pc;
+	const struct platform_device_id *id;
 	u32 enable_conf, ctrl;
 	bool enabled;
 	int ret, count;
@@ -313,6 +662,19 @@ static int rockchip_pwm_probe(struct platform_device *pdev)
 		return PTR_ERR(chip);
 	pc = to_rockchip_pwm_chip(chip);
 
+	pc->data = device_get_match_data(&pdev->dev);
+	if (!pc->data) {
+		id = platform_get_device_id(pdev);
+		if (!id)
+			return -ENODEV;
+
+		pc->data = (const void *)id->driver_data;
+	}
+	chip->ops = pc->data->ops;
+
+	if (chip->ops == &rockchip_pwm_v4_ops)
+		return rockchip_pwm_probe_v4(pdev, chip);
+
 	pc->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pc->base))
 		return PTR_ERR(pc->base);
@@ -347,9 +709,6 @@ static int rockchip_pwm_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, chip);
 
-	pc->data = device_get_match_data(&pdev->dev);
-	chip->ops = &rockchip_pwm_ops;
-
 	enable_conf = pc->data->enable_conf;
 	ctrl = readl_relaxed(pc->base + pc->data->regs.ctrl);
 	enabled = (ctrl & enable_conf) == enable_conf;
@@ -383,6 +742,16 @@ static void rockchip_pwm_remove(struct platform_device *pdev)
 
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
@@ -394,6 +763,7 @@ static struct platform_driver rockchip_pwm_driver = {
 	},
 	.probe = rockchip_pwm_probe,
 	.remove = rockchip_pwm_remove,
+	.id_table = rockchip_pwm_driver_ids,
 };
 module_platform_driver(rockchip_pwm_driver);
 
-- 
2.34.1


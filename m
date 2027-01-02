Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911398;
	b=wefESn8XscEWJG6mzqIk1Av1YvYdzq6f+fXpn42AC5TDbjqYNbYBiAxd76H4h278/cEv
	 dVvfVn9KV8nU5jVqsZFx44SiPcI1OCuhjOuZFdX/y/zKvUHlAEANPssxEVykSogMQax+u
	 B6CnC+gytua5FmlavdRpwTQpSuB+wszVh+BGuK1J26y0THxxpHDk3mj/di/4i3fwMZPr8
	 h3Z/70QRz8ZkGeTdRQskjwoxjddQ34LPoN366p13wouImVKZAkvw9DECHrCUX4A5cBAT2
	 XsJARON32y/5zEO7hM59oRCqXpHMpTfYzJu+e1oni2GG4wOktVU8Nl3lbtWm+J6Yl9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911398;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Aomt6+r8WJveh/R9vZpLy0wxz1CvwNAA6O4XEWVCRtY=;
	b=T2gKs5kwm545hPdOCE+Tr+KNI1Rdq58iis4GhNazeFYdwgSict5CY7k8eSXF2nlG2lGN
	 Lk4O1pESkry+mhmd7xzDJw9Ha2uAjXNgPQ0Ty1jbAA9L2jn62DROedqeZ/1FB7vqqFCxd
	 6D5zKHrPtPYuk7PPpwMAvozpX0IiED15LfQ9WnA9976Bz2E3yhljeeAdjJLGjSxAoSK6l
	 8SRhT24OqaiJCfS2YRdoT2eavVcvxAuFxhA4QSgCOVlc6yhas49QTdMlDQIRyGlooinC7
	 sBO2hGonstMzBAfrnjIKVemJ1cYndpSSunnEaAWk016bFmOgOa1m6X+gLVHtfUz5N8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HBDwAJ+N;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 814A7606A31F;
	Sat,  2 Jan 2027 17:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HBDwAJ+N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=Aomt6+r8WJveh/R9vZpLy0wxz1CvwNAA6O
	4XEWVCRtY=; b=HBDwAJ+N8pf/f/aj2lZFqvgffkoYusaHJHsNgqgb5+sQCv38Oo
	oiG6bOsZkvtLLmxXF2XKMA5RFqjcULxuq/il4mYneZoyhIBe11NcxC7yzF/d374f
	+kzNyHgweZ6yjqifkwLchN1ULkCiQS3If0IY0Q9wBk3b2P8RrYU8VLSY4=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQC3hjqcNTlrGglXAA--.61424S2;
	Sun, 03 Jan 2027 01:36:28 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Weidong Wang <weidongw@illinois.edu>,
	Brian Norris <briannorris@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] iio: light: rpr0521: runtime PM deadlock between rpr0521_runtime_suspend() and data->lock
Date: Sun,  3 Jan 2027 01:34:53 +0800
Message-ID: <20270102173453.1748-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ywQGZQC3hjqcNTlrGglXAA--.61424S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZw1DJF4UZw1xuw4kAr43Wrg_yoWrJr4kpr
	W3uFZ2yw1kG348KrsrZw1F9a95Gws8JFWDJr9Ygas7C3W3C3Z5tF15Z3WIqFWjyrWDJw1q
	qryxAa45CF1UtFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUydMaDUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQEACWs4JQCQ1wAAs4

Hi maintainers,

A static concurrency/deadlock analysis tool flagged a runtime PM
deadlock in drivers/iio/light/rpr0521.c (inspected on mainline commit
ec4bfec84a86 and iio.git fixes-togreg), which we confirmed by manual
inspection and reproduced in QEMU. (Note: this is separate from the
recently applied runtime PM reference-leak fix on enable failure in
rpr0521_set_power_state(), Message-ID:
<20261223-kbug-l3371-v1-1-d0964f98d107@illinois.edu>.)

Root Cause & Locking Cycle
--------------------------
rpr0521_probe() enables runtime PM with a 2000 ms autosuspend delay.
Commit efa86e9fa82e ("iio: light: Add support for ROHM RPR0521 sensor")
introduced rpr0521_runtime_suspend() acquiring data->lock while the
runtime PM core holds &data->client->dev in RPM_SUSPENDING, together
with the rpr0521_read_info_raw() path, and commit e12ffd241c00 ("iio:
light: rpr0521 triggered buffer") added rpr0521_buffer_preenable() and
the *_need_en/*_need_dis state tracking.

Meanwhile, both rpr0521_read_info_raw() (via guard(mutex)(&data->lock))
and rpr0521_buffer_preenable() (via mutex_lock(&data->lock)) hold
data->lock while calling rpr0521_set_power_state(data, true, ...),
which calls pm_runtime_resume_and_get(&data->client->dev). When runtime
autosuspend runs concurrently with either entry point, rpm_resume()
sleeps waiting for RPM_SUSPENDING to complete while
rpr0521_runtime_suspend() blocks on data->lock:

  rpm_suspend() [device in RPM_SUSPENDING]
    -> rpr0521_runtime_suspend()
      -> mutex_lock(&data->lock) [blocks]

  rpr0521_read_info_raw() / rpr0521_buffer_preenable() [holds data->lock]
    -> rpr0521_set_power_state(data, true, ...)
      -> pm_runtime_resume_and_get(&data->client->dev)
        -> rpm_resume() [waits for RPM_SUSPENDING]

Because this cycle crosses a mutex and the runtime PM waitqueue,
lockdep does not report it, and both tasks hang permanently in D state.

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y,
CONFIG_DETECT_HUNG_TASK=y) on ec4bfec84a86, an out-of-tree module with
a simulated regmap (using a kprobe delay at rpr0521_runtime_suspend())
raced pm_runtime_suspend() against rpr0521_buffer_preenable(). Both
tasks blocked in mutual D-state wait across our 4.5s watchdog window
and produced khungtaskd blocked-task stack traces. No physical RPR0521
hardware was tested.

Design Questions
----------------
1. Currently rpr0521_set_power_state() updates als_ps_need_en /
   pxs_ps_need_en before calling pm_runtime_resume_and_get() so
   rpr0521_runtime_resume() knows which channels to enable and sleeps
   100 ms for the first measurement result. Once
   pm_runtime_resume_and_get() is moved outside data->lock,
   rpr0521_runtime_resume() runs before rpr0521_set_power_state() can
   take data->lock to update those flags. How would you prefer to split
   channel enablement, error handling (keeping in mind maintainers'
   feedback on the earlier thread regarding unnecessary rollback
   complexity), and the 100 ms settling delay between
   rpr0521_runtime_resume() and rpr0521_set_power_state()?
2. If the outer data->lock is dropped around rpr0521_set_power_state()
   in rpr0521_read_info_raw(), should rpr0521_write_raw() (for example
   IIO_CHAN_INFO_SAMP_FREQ modifying RPR0521_REG_MODE_CTRL without
   iio_device_claim_direct()) or other regmap accessors while
   RPM_SUSPENDED also be coordinated with runtime PM / direct mode?

Best regards,
Pei Wang


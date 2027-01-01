Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.6.4.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818546;
	b=4dnzTlyMN+Wvt3wxHxZfSfcS5uM/dDfHxi6+tl7XZeNMPjXWRtN7N2iOFU28VSsert6B
	 MMsp8tUuLWdzlBxWezOzqJqqUtdWw8W7Xmrb2aFvAgC1PHTgCXsy4mgMAvTRZFy5y/TYh
	 MC7awoBnkiQSxk7XSM07u27wQrkJNP6RdEf2RTKWBPu4rg2qmskgZ4YOIwIrn1QsbCd7O
	 Rhu4Rtqn25eloak/zqc/fyrcz5bNWIlpfCUDlHyepx6OjRaPC0FdKnCS+IrAwTQcwhEMU
	 2wh6vBwMwpCstP3jXL+QR2eP1sKcaBUHmNgTmLQcaU1H8yPpOEWyJ0OTVfUy6TWwIvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818546;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=hsJQ5yMbET4fqDbbiWw9pHr/7TIdkJO3h3r8uc11990=;
	b=yetvB1s1ackz3V22NHZBoRSy2DWlF9Q0561IG3fzchztwQGU9ESo6x5EP4cCIPkGKguB
	 LtBzknp9zMimC5yV8o6lwOCLnAKYcrGXcArvUNYenRVFuaHAtQRwNJ2BV2FnWk/wi4AHj
	 Cq07lHWY/z9mV0xphx9CJzFMIzFjmLrMLsMxnABrimpEKiGezE/HH4B/eRdJ+GVYMWo0s
	 Yx7skWPtGLZfTcQs7hUBc2ZyNtPLfB+tZSbFXICdiWmfSwF01o7VhoAsHOEUxtJY40suj
	 TPFhRaniwGnZnJifbQjsfTACEUinPWnTzadHGdeZifgZuEjy6+G9c12sx/cj3xkxrwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FpWUbwfA;
	arc=none smtp.remote-ip=101.6.4.71
Received: from tsinghua.edu.cn (smtp47.tsinghua.edu.cn [101.6.4.71])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55767606A696;
	Fri,  1 Jan 2027 15:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55767606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FpWUbwfA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=hsJQ5yMbET4fqDbbiWw9pHr/7TIdkJO3h3
	r8uc11990=; b=FpWUbwfAOUb2JyqSHp6rJC+9mXHYUSk9Q1aYjftKEbqfCt8xqu
	RjDmYp0SzkbVLhPSXfuzjKjM2qg/Aj+ZKE8XKrPRwiq6H8pTyNqJnslfYz95ZgDs
	lAgxBvJP5sfNNntybUOfW4+bVXZscqvYpOsEEdyhON8XhFclWdJ2vmeLU=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQB3_rnryjdr121kAA--.62962S2;
	Fri, 01 Jan 2027 23:48:59 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] iio: imu: inv_mpu6050: runtime PM deadlock between inv_mpu_runtime_suspend() and st->lock
Date: Fri,  1 Jan 2027 23:48:57 +0800
Message-ID: <20270101154857.6377-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQB3_rnryjdr121kAA--.62962S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tw1DGw13Jw48tr17tFW8Zwb_yoW5JrW5pF
	WagFZIyr48WrWUXFyktF4kXr98Kw4FgrW7JrykGF93u3W5Cw10yF10qr1SqFySkr9xA3WD
	J3Wxta43AFy5tF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9mb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW5WwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	W8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr
	0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07b29N3UUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgQTCWs21LCAdAAAsR

Hi maintainers,

A static concurrency/deadlock analysis tool flagged a runtime PM
deadlock across six IIO access paths in
drivers/iio/imu/inv_mpu6050/{inv_mpu_core.c,inv_mpu_trigger.c}
(inspected on mainline commit ec4bfec84a86), which we confirmed by
manual inspection and reproduced on one entry point in QEMU. (Note:
this is separate from commit f22fd080b6f1, which fixed system-sleep
IRQ disabling in inv_mpu_suspend().)

Root Cause & Locking Cycle
--------------------------
Since commit 4599cac84614 ("iio: imu: inv_mpu6050: use runtime pm with
autosuspend"), inv_mpu_runtime_suspend() acquires st->lock while the
runtime PM core holds the device in RPM_SUSPENDING.

Meanwhile, six IIO entry points acquire st->lock before calling
pm_runtime_resume_and_get():
  - inv_mpu6050_read_raw() (via inv_mpu6050_read_channel_data())
  - inv_mpu6050_write_raw()
  - inv_mpu6050_write_event_config()
  - inv_mpu6050_write_event_value()
  - inv_mpu6050_fifo_rate_store()
  - inv_mpu_data_rdy_trigger_set_state()

If runtime autosuspend runs concurrently with any of these entry points,
rpm_resume() waits for RPM_SUSPENDING to finish while
inv_mpu_runtime_suspend() blocks on st->lock:

  rpm_suspend() [device in RPM_SUSPENDING]
    -> inv_mpu_runtime_suspend()
      -> mutex_lock(&st->lock) [blocks]

  IIO accessor [holds st->lock]
    -> pm_runtime_resume_and_get()
      -> rpm_resume() [waits for RPM_SUSPENDING]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module with a simulated regmap (using a kprobe delay at
inv_mpu_runtime_suspend()) raced pm_runtime_suspend() against
inv_mpu6050_write_event_value(). Both tasks blocked in mutual wait
across our 4.5s watchdog window and produced blocked-task stack traces.
Only one of the six entry points was exercised at runtime, and no
physical MPU-6050/MPU-6500 hardware was tested.

Design Question
---------------
Because moving pm_runtime_resume_and_get() before mutex_lock(&st->lock)
and pm_runtime_put_autosuspend() after mutex_unlock(&st->lock) across
all six paths must carefully preserve runtime PM reference-count
balance on no-op and error returns, we wanted to report the shared
pattern first and check whether you prefer that approach across all six
paths.

Best regards,
Pei Wang


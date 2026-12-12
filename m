Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047410;
	b=D/qvm0Sk7xyTvDY/+XvWRO0F9gTc+Hs0wAWgqAatz9PWiKyerv1fMvfh7eKdLAF5MFuy
	 PqbjKa1qhP6XHbmdbFKfCByaXGo9IV/7o8/trpa7dEgL3BcAp8DsNnZHfykMkBXnAcPxi
	 xJgB6lNMzgc/MUEn3+DYmO/CHWLZstP90RhTWqkjBR8ILxnDsCAiWEf86Qk2ICpSEVBcF
	 U0KXYao7b3o0/DgXSOir+8FfKlel+poQmC0vGMhk7ypUrY0Ks9eL5RodHuCQnJYw2Jqtb
	 Yli1hx4frWg6eNm8jjWwXxevo+fREfVTbt+IcXLDQLuMpDn9tjp1cjoUrcsjUQ6d0cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047410;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ZHeNsUPlHIvDxmMDmtowlr2MTTgibgIncqIkFPl4T5U=;
	b=G9ahebqj43rHHVcSBEmwrmUdiSlfqCK41gS+eq8Z8aYBRlm6mW2aUAzGP/JTj7DX3OVZ
	 eweJHDmSJqiDzRFQVkdy1MLnQePHRmuVZEe54m5nJT9/TEVRiwY7aOXQYazsKqW0OQEv7
	 qjcXgtUCR7+hpEM8543V5rL0heXyuEIz7tjiy2AHIra1UQ0L8daFeXxWiJDvWEsm2jPau
	 +CZNee5ur3iFR4tI5WsB+kQk1mhI3O6n4alCrT9/N1XdtBza93Wn8EjnRBX6jlUDMn+bN
	 6sYvJ626/eCqMCYrvrqX37eSNLwqIkoNknnNxtLM5DAM6dfSKrX+vIxSfRdsMtm6NkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fEwi5grq;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95ED5606A31A;
	Sat, 12 Dec 2026 03:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95ED5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fEwi5grq
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a97a354;
	Sat, 12 Dec 2026 11:50:05 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: pressure: dlhl60d: initialize completion before IRQ
Date: Sat, 12 Dec 2026 11:50:02 +0800
Message-ID: <20261212035003.2884907-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2685f4b7b03a1kunmcb60ec80100a78
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHk0eVhkZTx1DT0kYGEwYTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=fEwi5grqcqJxia2V3a+mI3gEPIJhgxqnZviXjdSMS8G9hOO1q+kvU+mj4A466AotKhMyahvfB+zAaeO0pm2H1zGv38nY6vSsmJ9IC+ynZmHyDhneOaDQXY+Kf5XSiddR+FmgmuiuX8A0H+w1xIkXHFA9AzyGd7GF4VfQ48EHDsU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ZHeNsUPlHIvDxmMDmtowlr2MTTgibgIncqIkFPl4T5U=;
	h=date:mime-version:subject:message-id:from;

dlh_probe() requests the interrupt before it initializes the completion
that the handler completes:

	if (client->irq > 0) {
		ret = devm_request_irq(&client->dev, client->irq, dlh_interrupt,
				       IRQF_TRIGGER_RISING | IRQF_NO_THREAD,
				       st->info->name, indio_dev);
		...
		st->use_interrupt = true;
		init_completion(&st->completion);
	}

The action is installed and the line started inside devm_request_irq(),
before it returns: the driver passes no IRQF_NO_AUTOEN, so __setup_irq()
calls irq_startup() when irq_settings_can_autoenable() allows it.  st
comes from the zeroed allocation of devm_iio_device_alloc(), so
st->completion is still all zero while probe sits between the request
and init_completion().

dlh_interrupt() calls complete(&st->completion) unconditionally.
list_empty() on the zeroed task_list compares NULL with &task_list and
reports the list as non-empty, so swake_up_locked() takes the first
entry of the empty list and reads curr->task from NULL - 8:

  BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
  Read of size 8 at addr fffffffffffffff8 by task sh/85
  Call Trace:
    <TASK>
    dump_stack_lvl+0x68/0xa0
    print_report+0xcb/0x5f0
    kasan_report+0x96/0xd0
    complete+0x5f/0xe0
    dlh_interrupt+0x29/0x40 [dlhl60d]
    __handle_irq_event_percpu+0x115/0x430
    handle_irq_event+0x59/0xc0
    handle_simple_irq+0xdf/0x100
    handle_irq_desc+0x60/0x80
    generic_handle_irq_safe+0x4c/0x60
    fire_write+0x47/0x60 [dlh_stub]
    ...
    </TASK>

The <TASK> and the generic_handle_irq_safe() frames are the test injection
path; from a real hard IRQ the same read panics.

The sensor is already powered when the driver binds, for example after a
module reload or when the EOC line is asserted at probe time, so an edge
can arrive in that window.

Initialize the completion before the interrupt line is requested.  It
only touches st->completion, which is already allocated, and it needs no
undo on the error paths.

Fixes: ac78c6aa4a5d ("iio: pressure: Add driver for DLH pressure sensors")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/iio/pressure/dlhl60d.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested in a QEMU guest on Linux 7.4.0-rc6 (292ac9b693fa) with KASAN and
lockdep, with dlhl60d built unmodified: a test module provides a virtual
I2C adapter and interrupt line, and a kretprobe holds
devm_request_threaded_irq() for 1500 ms so that an interrupt injected in
that window reaches dlh_interrupt() before init_completion() runs.  The
report above was produced in 4/4 runs.  With this change applied the same
test produced no report in 2/2 runs and the guest reached power down.
That kernel is built without CONFIG_IIO_TRIGGER and
CONFIG_IIO_TRIGGERED_BUFFER, so the test also built the two missing IIO
core files from the same tree into a helper module; the driver under test
is byte-identical to the tree.  The driver builds with no new warnings
with W=1 and with the default flags, before and after the change.  On
master b3b75d4f18c4 the patch applies cleanly and checkpatch --strict is
clean.

A reproducer is available privately on request.
diff --git a/drivers/iio/pressure/dlhl60d.c b/drivers/iio/pressure/dlhl60d.c
index 961888fd03a7..26a6fe07e68f 100644
--- a/drivers/iio/pressure/dlhl60d.c
+++ b/drivers/iio/pressure/dlhl60d.c
@@ -306,6 +306,8 @@ static int dlh_probe(struct i2c_client *client)
 	indio_dev->num_channels = ARRAY_SIZE(dlh_channels);
 
 	if (client->irq > 0) {
+		init_completion(&st->completion);
+
 		ret = devm_request_irq(&client->dev, client->irq, dlh_interrupt,
 				       IRQF_TRIGGER_RISING | IRQF_NO_THREAD,
 				       st->info->name, indio_dev);
@@ -313,7 +315,6 @@ static int dlh_probe(struct i2c_client *client)
 			return ret;
 
 		st->use_interrupt = true;
-		init_completion(&st->completion);
 	}
 
 	ret = devm_iio_triggered_buffer_setup(&client->dev, indio_dev,
-- 
2.43.0

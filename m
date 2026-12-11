Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017256;
	b=nNzsiIWwnUp/VokEzDs2mRjfJ3ws5gxuIFeqpQSMSgypjgUg5B5ZXpFK1rCYKDulSo1o
	 Kfa2YfseYzKuq+fTr/DmzioDIAbnG36ZQ75rOGnRfu7v2H1KwDdAOX3VaE5+pm2Q1OTCA
	 1I/mLx0cDklsQhBujLIhBA2z1H/pjd19xAHJ/LSd07tUJjsSRM5yZv2Fs+MC1cBHtlx5P
	 +MsKlVTvwOW0auYiSCrFZ0bsxVr95uMRpWi1JiuVS004OBpUbcKhqsA302y6BY9qlYRXd
	 eqSsq8ml4PgFSnzOd69eYGEmlFNVQD+1fx2MnYIkeJnTcEmEuV0erAT0WS5VOoL8xIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017256;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=crOBeu2sQ+fjoKO4/ZtL4QWvqZxTwT31TJzXVDPcFAs=;
	b=H/AqTX4cD8jaQrSPiQO+rgoJUPolhRcH+PKsFpxN/EXphvrNuEcN37Jv/9j8sZfugNSO
	 4dS/qC0w+R0QSdu5u55SJS4YJa0a7pjM0XPJAmcXZ6K0WexAk+3RhSLNAUO+bydjqMiW5
	 mybwd2IKL4/s03e7HAfNYKbLgeB/cs5Rz1NuJzigQqF5U33swiGahPW2ZWKF6eIaq+KCG
	 0sIepw1IMt1b1q3XbVtxCA9uyXm+45j7EgHzGypUJqfQvN78UNJMEBmtzKbkkX0wu+SnR
	 f+6pY36+7Lipm28O2OBaIAOP4qK/KtflWQ/K3yOC9TpU/fux2WU3NEvKnshDOeGWepQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DrkMotBu;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4585C606A31D;
	Fri, 11 Dec 2026 19:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4585C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DrkMotBu
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2d6bd0;
	Sat, 12 Dec 2026 03:27:30 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Pan Chuang <panchuang@vivo.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: light: opt4060: init completion before IRQ request
Date: Sat, 12 Dec 2026 03:27:28 +0800
Message-ID: <20261211192729.2254076-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa266932c2f03a1kunmce68c3b4ecb2c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCH0hKVh9ITxlMS0pMQx1LH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=DrkMotBuDCnbO1txuGlgf75PDYvTkbfLKmuQFIDqDl180NBtp+lJcrhyX/KhDH1j/LnTXYldDh+zjK+84k2wxW/qCvdivfbeQeTpWYoDSSSzOeYL/z678F7CdLVWStT0LXiHm/bxGhsOfirF6z4J5xH0jQL6dsd9UKY3proqntg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=crOBeu2sQ+fjoKO4/ZtL4QWvqZxTwT31TJzXVDPcFAs=;
	h=date:mime-version:subject:message-id:from;

opt4060_setup_trigger() registers the threaded interrupt handler with
devm_request_threaded_irq() at drivers/iio/light/opt4060.c:1204 and only
then calls init_completion(&chip->completion) at :1210.  The handler can
run before devm_request_threaded_irq() returns: __setup_irq() links it
into desc->action (kernel/irq/manage.c:1796, v7.3 :1789) and starts the
line (:1773, v7.3 :1766) while the request call is still in progress.

opt4060_irq_thread() reads the interrupt status register and, when the
CONV_READY bit is set, calls complete(&chip->completion) at :1154
unconditionally.  chip lives in the iio_dev allocated by
devm_iio_device_alloc(), i.e. zeroed memory, so the completion is still
all zeroes at that point: wait.task_list is {NULL, NULL} and the wait
lock has never been initialized.  complete() locks x->wait.lock and
swake_up_locked() (kernel/sched/swait.c:26-30) sees list_empty() false on
{NULL, NULL}, so list_first_entry() produces an entry at NULL minus the
task_list offset and the following read of curr->task loads
0xfffffffffffffff8.

A CONV_READY interrupt delivered in that window reaches the completion
before it is initialized; the fault happens in the IRQ thread, which then
exits.

Move init_completion() before devm_request_threaded_irq() so the handler
always finds the completion initialized.  The failure path is
unchanged: init_completion() cannot fail, and a failed request still
just returns.

Fixes: 0c6db4506ad0 ("iio: light: Add support for TI OPT4060 color sensor")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/iio/light/opt4060.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
opt4060 module built from the unmodified v7.3 source and probed through a
virtual I2C adapter whose client IRQ is an irq_sim line.  A kretprobe held
probe 3 s at the return of devm_request_threaded_irq() while a kernel
thread raised CONV_READY every 10 ms: the unmodified module reported "BUG:
KASAN: out-of-bounds in complete+0x5f/0xe0", Read of size 8 at
fffffffffffffff8, with opt4060_irq_thread+0x1ea/0x2e0 [opt4060] in the
stack, in four consecutive runs with the final stimulus script.  With this
patch applied the same test produced no report in 2/2 runs and the
interrupt counter kept rising across the window.  checkpatch --strict is
clean.  The two mutexes initialized at :1212 and :1216 are not reached from
the handler on this path, so they are left where they are.

A reproducer is available privately on request.

diff --git a/drivers/iio/light/opt4060.c b/drivers/iio/light/opt4060.c
index 8253a6a8bee4..09cc95c0349c 100644
--- a/drivers/iio/light/opt4060.c
+++ b/drivers/iio/light/opt4060.c
@@ -1201,14 +1201,14 @@ static int opt4060_setup_trigger()
 	if (!name)
 		return -ENOMEM;
 
+	init_completion(&chip->completion);
+
 	ret = devm_request_threaded_irq(chip->dev, chip->irq, NULL, opt4060_irq_thread,
 					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
 					name, idev);
 	if (ret)
 		return ret;
 
-	init_completion(&chip->completion);
-
 	ret = devm_mutex_init(chip->dev, &chip->irq_setting_lock);
 	if (ret)
 		return ret;

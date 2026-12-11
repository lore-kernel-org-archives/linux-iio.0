Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017140;
	b=QY7kMghxVJtXmCXfVGCAGQ08CtwvNCiehr7yUqe4OxmkSD+U6ciqIFpImRvRahlJYk2+
	 nzdQnVDgbcxAJ3MxGNjmJsCnyMTUKiyB+eC7NOEEQJrKuH/QsV9B6YT7vAFD7+Zmb6Idv
	 WkLObOtgsuCua0HxMeZ77nAZhEsFfBvPjvOJsA5BUs+eHpSbwGm4eOagNK/xiO5YSbnI+
	 Uf35jSW0RHpKjyuVX7lW++Reva7wpAU3ueOS09byE/KEj4KhK13736nH6NhR5Aj9FZZm8
	 vlWyJDf9Yfp+iXCuDaDAZK6EEQvHkuq3O3Db4q6pg3koJ96MCfEBZz5v569OnchxtGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017140;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=XSOz40d6kCb/TPfdyYu/vFTmKnofWof49kK4+jF8Uhc=;
	b=Mqc/hEC4PbQKBrml/kM2HtYv3bl4v8Wqya1swvwO9x7DVcClNlS+SsOxazo7+jk/xSSu
	 vEwdmo/2AvcDhxDiFvXY3qFGd4CyEMWqW5K+c0RzsrEzwNsjsBHSTRIJjnep/uq1kOkgs
	 UbvuElalXMFuTg4fAw9T0UW9DXiiqYYrUvRE3Ln+1v/m1fQnPqyox78cbqeZvvQc/o0Z/
	 5d2Arm3xXDoChjlaokfTXPs+RJXVDueTxq9RpgvpIfHvgNYUuQnfIq7IRDNQhH/eb/mCT
	 /WeJw6npFS/a6Vkex0BLrjAM140yZ9MnHDkyZc9Z5FB8qj+CpdqDOkBSGs0uVAq9Uhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="JU1s/Qcg";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229F6606A31D;
	Fri, 11 Dec 2026 19:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=JU1s/Qcg
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2d1489;
	Sat, 12 Dec 2026 03:25:36 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: light: vl6180: init completion before requesting IRQ
Date: Sat, 12 Dec 2026 03:25:33 +0800
Message-ID: <20261211192534.2248271-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa266916b6203a1kunm3ecb1f01eca25
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSBpCVksfQx1NHkhITExCSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=JU1s/QcgHsh1DHIeZOQbQxNk6JkRdpcH/WK2lRooBLrTK4PbMXFrjcs51ZAVbGvQI2vy+bYdmnuc5DkadRoWSmObHXfR9ZoUf2BL1ZGvH3My3EWx7KrXcuqtJFJakdjljIsXG5ysH+Ze1T9Imrq5Hs8S4V2WTzk3wz8TmWOYMFw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=XSOz40d6kCb/TPfdyYu/vFTmKnofWof49kK4+jF8Uhc=;
	h=date:mime-version:subject:message-id:from;

vl6180_probe() calls devm_request_threaded_irq() at
drivers/iio/light/vl6180.c:719 and only initializes data->completion at
:726.  The handler is live already when that call returns: the driver
passes IRQF_ONESHOT without IRQF_NO_AUTOEN, so __setup_irq() runs
irq_startup() and the interrupt is enabled before
devm_request_threaded_irq() returns.

vl6180_threaded_irq() runs from the IRQ thread in that window.  It takes
the else branch of iio_buffer_enabled(indio_dev), which reads the zeroed
currentmode during probe, and calls complete(&data->completion).  The
completion comes from a zeroed allocation by devm_iio_device_alloc(), so
wait.task_list.next is NULL.  list_empty() compares that next pointer
with the head, sees the list as not empty, and list_first_entry() turns
the NULL into 0xfffffffffffffff8, which swake_up_locked() dereferences:

 BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
 Read of size 8 at addr fffffffffffffff8 by task irq/26-vl6180/83
 Call Trace:
  <TASK>
  complete+0x5f/0xe0
  vl6180_threaded_irq+0x5d/0x70 [vl6180_bundle]
  irq_thread_fn+0x45/0xb0
  irq_thread+0x28f/0x4b0
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>

A kernel without KASAN faults on the same address, so the IRQ thread is
lost either way.  On a lockdep kernel the zeroed wait.lock is also
reported as a non-static key just before that.

Move init_completion() into the client->irq block ahead of
devm_request_threaded_irq(), so the handler always finds an initialized
completion.  init_completion() cannot fail and allocates nothing, so no
probe failure path changes; a complete() that arrives before the first
measurement only sets done, which vl6180_measure() clears with
reinit_completion().

Fixes: 3a545861716b ("iio: light: vl6180: Added Interrupt support for single shot access")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on 7.4.0-rc6 (292ac9b693fa) in QEMU, with the driver built from
unmodified source as an out-of-tree module named vl6180_bundle (KASAN,
lockdep, DEBUG_SPINLOCK), and the window after devm_request_threaded_irq()
widened to 1500 ms by a kretprobe.  Before: 3/3 runs produced the report
above, with the same signature in all three.  After: 2/2 runs fired the
handler 14 and 15 times inside the same window, produced no report, and the
guest shut down normally.  checkpatch --strict is clean.

A reproducer is available privately on request.

 drivers/iio/light/vl6180.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
index aef8a5333442..219345866a9a 100644
--- a/drivers/iio/light/vl6180.c
+++ b/drivers/iio/light/vl6180.c
@@ -716,6 +716,8 @@ static int vl6180_probe(struct i2c_client *client)
 		return ret;
 
 	if (client->irq) {
+		init_completion(&data->completion);
+
 		ret = devm_request_threaded_irq(&client->dev, client->irq,
 						NULL, vl6180_threaded_irq,
 						IRQF_ONESHOT,
@@ -723,8 +725,6 @@ static int vl6180_probe(struct i2c_client *client)
 		if (ret)
 			return ret;
 
-		init_completion(&data->completion);
-
 		data->trig = devm_iio_trigger_alloc(&client->dev, "%s-dev%d",
 						indio_dev->name, iio_device_id(indio_dev));
 		if (!data->trig)
-- 
2.43.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907384;
	b=MGZW/n6KBh1mwf5NPEFrEc2yOpy8VV+yvBY3Qc75JM1Tfpjdph8G8VPxDdRajOms1ZLx
	 NazN/QHhCBqccEyYLC1C/UTQC4XOMokZLX0aOWDQuJEg/aaZLEn3scuEdWKnE5xiuycCJ
	 Hvp3k2TL0W5DWtQJ04MFRCdCoLcbUU0jUnioI3mKpUCbcQDB1cSdmk0sB+/H8VKNtw/NE
	 963WjKlqTJhfxXZwHsq1zzuGB5uRYJIs7gQJSX7c12X3wfe6/WayIPlpTBZkeWEXSC8tz
	 iFth21XDnLY8iBZCjRdL/Bi42OW6jegtIp5hp93kqJtNRnGOMrFCG+JhDdwtivML2Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907384;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ypSz8P344wyY2w0j90jKBZPRien1NTEqxxdG3RUESpg=;
	b=UpmCocsj39sJEK4CN24txoY3/EeoNyKhdRAk08VDPZeXtroH79u3gED1p6tnClVc1f5F
	 h9IU+lddCKQ3dpHsF8w2RfCsSFzgCM6H1ouiirVyjf0dRsFLh1awTdu/fnRUrEPyuJB4D
	 BgqzGS8r1h7bC5xyFCnEPZDBEVYymgsp4X898IZX9loCjhHhVYe7VIjzdlCmymWYDuue6
	 doDgMi+iHS6VfUW8srLxmg2jphLm9SJVAx+RzSJTiCi6ountsquHV3g/EnttFKg6HeBJH
	 vt2oaJdWbZBn+aIBCqEO9FrGy07QTomNa+2PulcsOE7FjgYoKJGKHnVDAQVlY3hrk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=akNWa1Zj;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE69606A31A;
	Thu, 10 Dec 2026 12:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=akNWa1Zj
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076dbb6c;
	Thu, 10 Dec 2026 20:56:17 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: antoniu.miclaus@analog.com
Cc: nuno.sa@analog.com,
	Michael.Hennerich@analog.com,
	jic23@kernel.org,
	dlechner@baylibre.com,
	andy@kernel.org,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: filter: admv8818: init lock before clk notifier registration
Date: Thu, 10 Dec 2026 20:56:14 +0800
Message-ID: <20261210125615.1026813-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26006a38103a1kunm637288f793d21
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUxPVhpLQx1KTExCT0pOQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=akNWa1ZjEkfwKLNv4exHAYs6g+25f7Zt/eHTqxqMPjqK3e1T/8fRuOh8TCgDiXUcURnVGivP5tN0pWCqmnZDtbHKQjXnfX2SNvx6/gN9fswz6q/jDBFpPQGXVbfqxT7jgoeeVwlLmQVZSNjVKTp2nuPwW8zwrRxO1m4Ru83g+q4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ypSz8P344wyY2w0j90jKBZPRien1NTEqxxdG3RUESpg=;
	h=date:mime-version:subject:message-id:from;

admv8818_probe() publishes the POST_RATE_CHANGE callback
admv8818_freq_change() to the clkin SRCU notifier chain via
admv8818_clk_setup() -> clk_notifier_register() before it initializes
the driver mutex with mutex_init(&st->lock).

clk_notifier_register() drops the clock prepare_lock before returning,
so a clk_set_rate() on the same clock from another CPU can run the
notifier while the probe is still between the two calls.  On that path
admv8818_freq_change() -> admv8818_rfin_band_select() executes
mutex_lock() on st->lock, which is still zero-filled at that point:
the container is devm_iio_device_alloc() (kzalloc) memory and nothing
else initializes the mutex.  The bad magic is only diagnosed with the
mutex debugging options; on a kernel with CONFIG_DEBUG_MUTEXES this
shows up as

    DEBUG_LOCKS_WARN_ON(lock->magic != lock)
    WARNING: kernel/locking/mutex.c:625 at __mutex_lock

with the notifier call chain on the stack.

The notifier is only registered when the clock exists:
devm_clk_get_optional(dev, "rf_in") returns NULL when there is no such
clock, and admv8818_clk_setup() then returns 0 before registering
anything.

Fix by moving mutex_init() before admv8818_clk_setup() so the lock is
fully initialized before the callback can run.

Fixes: f34fe888ad05 ("iio:filter:admv8818: add support for ADMV8818")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a 7.4-rc6 kernel with CONFIG_DEBUG_MUTEXES, CONFIG_LOCKDEP,
CONFIG_PROVE_LOCKING and CONFIG_KASAN enabled.  The ADMV8818 hardware
is not available here, so the clock rate changes were driven from a
stub clock provider and the probe window between
clk_notifier_register() and mutex_init() was widened with a kretprobe.
Unpatched driver: DEBUG_LOCKS_WARN_ON(lock->magic != lock) fired on
the admv8818_freq_change() path in 3 of 3 runs (runs before the stub
was working never opened the window); with this patch: 0 warnings in
1 run in the same setup, with the notifier callback still invoked
during the widened window.  Driver and patch both compile with no new
warnings with default options and with W=1.  Against master
07aa4b02beee the patch was only applied with git am and checked with
checkpatch.pl --strict.  A reproducer package is available on request.

 drivers/iio/filter/admv8818.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/filter/admv8818.c b/drivers/iio/filter/admv8818.c
index b88689e60cc8..b29ffdc64fff 100644
--- a/drivers/iio/filter/admv8818.c
+++ b/drivers/iio/filter/admv8818.c
@@ -771,12 +771,12 @@ static int admv8818_probe(struct spi_device *spi)
 
 	st->spi = spi;
 
+	mutex_init(&st->lock);
+
 	ret = admv8818_clk_setup(st);
 	if (ret)
 		return ret;
 
-	mutex_init(&st->lock);
-
 	ret = admv8818_read_properties(st);
 	if (ret)
 		return ret;
-- 
2.43.0


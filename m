Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140192;
	b=38oyER0CgVUasDwhw+yvtUcEwguSV+IQYIHZhtpZgT5XxNfOB21jxBi8CVRt1VmT/UyS
	 6Bt6qj5tOuoczoQRxs4PmtyHEympF1m1MNcNV2UFXOcSR0rv3mr1x6KJVBA2jhGV+d4nH
	 dsNHU5MNHqjPZUvrWfKr6lh5qrBFacFt6EZlPbL62gD55Bw2FmXKDKMugdgrdE60URFX0
	 0+RLoFchUxC8F2iIhdzklwLulWcars9QYl+rXiv6Zw7GpwqvSH7bj4OWqJY7GZMq6/0vY
	 UQ/9qoMh8Oq36hrFwFM0n34QWDVq/oUVYwmLWY4aDxrmylzFHg5N2mHxgvBLqTITwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y5FU9oF6DrQU3ZcjCD1DpHY5GMURPSIZ4zsBM1NONh0=;
	b=eZC5QP4+g105szNnlI5X3DIcvDnWa78mPxHfafpsDh9SsNKl4FP5+SLeWiAuP9vAJ8gm
	 m2/FzT80khdyBj3XNHvTqkNpF+Mht+JIUzBySnz1NnH6kPb/4q1x+KTfdhc/95gCT9roU
	 sDvnQqxxaxsMQEsVnnSQBVz9V93tIUiTb162kwseaT517Gcrcgakp2ekEfGkSV0kmYSYB
	 RE0FvR/isgAGpqxA/nLs33ngNAEokJmbOdywgcxTMpwIWxipIbwpoMr6pH+dK/kpXIlkM
	 Sgy8L47Pi1IGUek8ggQ1ueTDF03MVa9V18TwLBXNTC5+XlAfY6vsfKpdGi5yIFG6jPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyGRDh0O;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6EF606A320
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 15:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6EF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyGRDh0O
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so3045903a12.1
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 07:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140191; x=1796744991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5FU9oF6DrQU3ZcjCD1DpHY5GMURPSIZ4zsBM1NONh0=;
        b=jyGRDh0OpECx3Eq1thxoG8UakTd2OkBUCgNPvImi1UF1RVuv9qTeamcpzMR6Y0D0YE
         wdcHsZGwv1H6WkHPxTJ1dHc1sEhOBowIxNqmQsbU8Uo0XrUJ2Wt7evFdrDkgnILHZTzP
         0XhnrK4kaogC12oUK8bqqvGNRe3TprmuUdPfAVud9qJBXuBiCOW/XbFCovR0yniNMZS/
         n7Q2nYiteMUEs3cPCTKvcmO3fWAxNqc4Dp8QunqarZTFZPFkY+daqvgWvWAQEXsNgGs0
         Y8rUBuqhZCDbpmz2Mij2Ad7NLqQgtBXoXr5Nq2Ht9w7h7fn06adj4A2hvne6pB+t25J/
         i1Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140191; x=1796744991;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y5FU9oF6DrQU3ZcjCD1DpHY5GMURPSIZ4zsBM1NONh0=;
        b=T/vHDLBi4NjMWwGMIKgl9Lox+mDxgrDSYuaA592E9jusSBW4Ysj75RQe/Mtb3fYhbw
         fyhzrbQ7BywY8CK+swTtIem4OMFiZDjCEmnON14AidJ5VLpOOsfAupD6Lm6tGqBlrx5v
         aRL64bnFZdZ9xt5KuyJqmomPZGARVMFNblB2blP/1NOpRnNymvBnwWeCo5lOlELMybQO
         dMyqBCsdiRuSPUYRgxrg/CzRu3Rsf9RmzkbY2I8Qc/jLEQD4gjLtrd7u0Ty37ma9jSBw
         h/bWKmIC3N5sL30C0uwgMZJFY2QgHcwRjy51PKIoaLhzlqRDr6rWIhfTcmy53R9pQ+Vi
         GvjQ==
X-Forwarded-Encrypted: i=1; AL+hErGSMPuGMZKm5vLXCa94QLhQ7ykZbN1RMa9fLL7xQSlIWEdXVaNKs07KXAsCe4feoNTkrzFo9ap+fps=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U28IPWDEoR8wt1H5+Dy8rPowa/qkp259Z7PZ3oIHGtP5oyKb8
	mbYPk7Y/JanqBXaZlFv4QekLSAwMRNAhrRtDMifz1fbGy6SnazuSuV75
X-Gm-Gg: AZFdTZfjAC8oWnUFX6n2aQngVYhRg+ohfyVCuN1u+VVLZvjRCzTTbw+KKzv9QSgrkhx
	U4xD4P8T52ir0OptjTdspqfy7Kxh4/laOCBgvAg0tbBfyR0emZFDTrqz8dDeaW37hH+fPJ6T6Dk
	FE5Or7fD8ir/BOPyUED59D0//9NoyBc8+u3cYzmF+A/UNpVlA1lv3jY4me/3jHTf22+HTgAflCT
	lWzICykn4s7IEvtFxjwx6EbuRQFYOKpUUCFbGvlMI1H+tcNRg63TdPvEG0z4xLXAMfI7HEpFOZg
	Cgm925q8gRTIqpQdFeY3WpuKr7At3Wh8lULqG62+BVd0votv1O/6wqCz/7lps/fD+W1+qiS9J1v
	uA5Xv0IhD/8n6mYzsXz6M71gjn0DYwfj3iCO3PpgY4VaotWxpTb4BPG597m/5JAZmB3rL1fPdC1
	sISx10j8yOBmkGlgrdjTJiZOFfHolHb/WNugmwgO+Jf9402f3koayTgoBLsDVNq/sy4xC3QEoPY
	5GUIPMzYWOHkPMRc5EvKGF8YYvef6yDh+7EHLi+L2/XHdyr4eV6Fg2rD8hFzdxu2W+vSoObM9FD
	hO3QMC0syzq6RDSmM498N/+pAh/KXbvx9sOo5s3LLMxcyqJK3g5t0c1BWJGz2UYTj8rxefEnjcA
	MBn57cyAJfvG+WS9+2UGPhl28AldS
X-Received: by 2002:a05:6a21:4eb2:b0:3e1:a402:680c with SMTP id adf61e73a8af0-400ad778159mr30927299637.21.1796140191123;
        Tue, 01 Dec 2026 07:49:51 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d002a77sm19814444a12.16.2026.12.01.07.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:49:50 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Changyul Lee <lcy8047@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: iio: trigger: hrtimer: use-after-free when the trigger is removed while a buffer uses it
Date: Tue,  1 Dec 2026 23:49:46 +0800
Message-ID: <20261201154946.904264-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

Hi,

Removing an hrtimer trigger through configfs while a device's buffer
is using it leaves the device pointing at the trigger, and the
trigger's iio_hrtimer_info is freed under it. This is with
8fb20cdf9c86 ("iio: trigger: free hrtimer and loop triggers on configfs
release") from fixes-togreg applied, which fixes the plain mkdir/rmdir
case. Without that commit, the buffer disable step below gives the
same hrtimer_active() reports.

Reproducer (QEMU arm64, KASAN, iio_simple_dummy with buffer support):

  cd /sys/kernel/config/iio
  mkdir devices/dummy/d0 triggers/hrtimer/t0
  D=/sys/bus/iio/devices/iio:device0
  echo 1000 > /sys/bus/iio/devices/trigger0/sampling_frequency
  for f in $D/scan_elements/*_en; do echo 1 > $f; done
  echo t0 > $D/trigger/current_trigger
  echo 1 > $D/buffer/enable
  rmdir triggers/hrtimer/t0          # succeeds
  cat $D/trigger/current_trigger     # still "t0"
  echo 0 > $D/buffer/enable          # 5 KASAN reports, hrtimer_active()
  echo 1 > $D/buffer/enable          # 22 more, from the timer interrupt

After the re-enable, the freed hrtimer is started again and the timer
interrupt walks it:

  BUG: KASAN: slab-use-after-free in timerqueue_linked_add+0x2d4/0x344
  Read of size 8 at addr ffff0000117036b0 by task swapper/0/0
   timerqueue_linked_add+0x2d4/0x344
   enqueue_hrtimer+0x1bc/0x480
   __hrtimer_run_queues+0x5fc/0x8e4
   hrtimer_interrupt+0x320/0xb20
   arch_timer_handler_virt+0x48/0x6c
   ...
  Allocated by task 102:
   iio_trig_hrtimer_probe+0x4c/0x25c
   iio_sw_trigger_create+0x100/0x200
   trigger_make_group+0x38/0x80
   configfs_mkdir+0x3a0/0xc60
   ...
  Freed by task 118:
   kfree+0x1e0/0x590
   iio_hrtimer_release+0x14/0x20
   config_item_cleanup+0xf4/0x174
   config_item_put+0x84/0xa8
   ...

As far as I can tell, iio_trig_hrtimer_remove() unregisters and puts
the iio_trigger, but the consumer still holds its reference through
indio_dev->trig, so the trigger outlives the removal while its
iio_hrtimer_info does not. Disabling the buffer then calls
iio_trig_hrtimer_set_state() on freed memory, and enabling it again
re-arms the freed hrtimer.

I am not sure what the right fix is: refusing the rmdir while the
trigger is in use (drop_item can't fail, so this would need something
like configfs_depend_item() when the trigger is attached), or keeping
iio_hrtimer_info alive until the iio_trigger itself is released. I
have not checked the loop trigger in the same way yet. I am happy to
test patches.

This was found with a configfs/sysfs fuzzing script; the analysis was
done with the help of an AI coding assistant (Claude), and I ran the
reproducer above.

Thanks,
Lin Tzu Yang

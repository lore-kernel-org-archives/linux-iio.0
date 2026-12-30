Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624148;
	b=MjqeU50EWGh+vK3s5gdLjflPFLlyHnRnw1JhZazTvR63PltxNoy8gVncc6fB44VcJKzd
	 XkH55JKDpEOadttV5oS3obuWBJReY6BBSP1fdHs14AY+JLz7yCgdWGR+srR0DQDF0De0v
	 /19/pVXy+8Ar2t4g0LnBgxY59+k6ijq7mfrKVH2Y8cS4uwAJxmk5ftNo2fsQ7uvf8Oxn+
	 l/ZyLz3ualH9fhKIzn6w5tFn4pTrJNtXDz9tZo6nEs7G4kqwKIBCShTbFrwpVp8dU5RdU
	 bCCUzrbKeGKhrxh69hYDMVkwlIgIr5GvsQQorKvcEByBq9lpBBie1QET5d/9xo2qCrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nLHRivMDRyvUT9rmTo0k/FdM9Ygm1AejiKyavQkdhiQ=;
	b=SuxbjI8EoM+3P4oRO91rZ1oYcdrgAVYb0f8ja0BnlC2AKFtCxapKz31Rx16EhhOQDm9J
	 494zylre61fJQ3S5qOq3ZzRKLhB1iLxh/Ho8koivI71ZqZhJOid7grxkrDKCPC24y9IAc
	 VKWk1RZXI4TwBnAFYc+TpfNXQNmAit1IL/LQivEF29lv1fU/uIpU48LIDmvlvgUJtzt9C
	 j7FH0KSsWRzZ/eF6PuZa+SHqqebmKF9pjr0zoSZmEJLe7Lq31NsYUKupDw9kszo/ERia3
	 3V2E5IOE8aFS+AYWALPK18hwLMNwEsgBjaKOGEjXGJyYCTh0zqh/REq6rdYZG6FMlCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9O6iM3P;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B925606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B925606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9O6iM3P
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so13200048eec.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624147; x=1799228947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLHRivMDRyvUT9rmTo0k/FdM9Ygm1AejiKyavQkdhiQ=;
        b=q9O6iM3PDsBSpg3dTrOXEYyehb+5bruo757EHCEK/WRHEGeSqgDlyiet2TqapQkcNo
         xpYJAB0VQxYz9vJGwv1dxXVfVpfTP6d1WxZbUvNPCyiK6Qw/++C/oMylbrG2kO8JR89+
         id2YwdYNIwv/8h28/VHcbqyGicc32RzViZMWMUjmoPDLZgD0WiYg5QCOi9orGqOaYfO/
         3vfai+IJA5Y0VtIDhMgyHjoO3gxJQBb9XFS0OAuTKJDgXc7sv81CPi4oNZlW/KyG7k0P
         2uLG5BO1BfiTplojIghvcSnyGo/MwgPjqJbx6HyUDIWfZeKTPeITYuyV+yziSBmNY8s/
         jD7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624147; x=1799228947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLHRivMDRyvUT9rmTo0k/FdM9Ygm1AejiKyavQkdhiQ=;
        b=nyguQWyNcMhgozFQBvzw/hxUWCDjjC42qbq7HEPlxmTI1chJyK+YJVcQ5gWnJyvx4t
         fLnKaNIDPHv9ubeT/jG2Ax91f+Ad93GcZKowIpfWTMqyVSG3gibn+tlAps2VbWQdGeaX
         TCs1hK4V+6QTW7NFFGqO3LikolGmXLned8U9RPFmor0eztzd83DMCNWN4NVWwNVNmNbw
         2xFf4P+8z0zJjpqE6pzkB20FWHvtgvqa5f8YcKn1MdtnHFkpGEdsdqeGbqtAiQqNd0im
         EkEzNc6JA+ckvi8oX7ictaJzgm3tWj+HJGqgp6N5NDQzA7B/PN6WZV2XSGEgCZ1QqFhp
         6unA==
X-Forwarded-Encrypted: i=1; AL+hErHMm5UbX71Azr/riHGYsczAnU+gIu6xYbisBLiPg+3EGrK+Gc7d3UvBsHHB5tvRCDi1v8GZrYY9VI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDOKCil+pUxOxrXZGkrCyGZ3AFKJENSBpwNBwpo+bg66UnFbzN
	87XTniVaX53GusUwUbOBdiCnZipKpk4yCZ47M5cV4QMrYeXgMwWXOwws
X-Gm-Gg: AZFdTZc9zjYEtM06omokR6JCSa3rvcEzI/oIe/2Wo0WRTEuoNR2jmdPwj+6BqNoptUO
	20cLoEqYHV84hgcpqb5fljFwIIQfzcfqTcnvEOqeo/4ozkB6a+6KCzaestGgBpg0CDbIhDoECk4
	xWgSaUU8JkygrW4oYmdTYlYsH45WjkMpX1NH88vVYf7b/sx/IRrcbfKnNjAo3S41qz9Rm2DlbYY
	GP9ViXWkBMKnySy9+9H3yZfPlOGuqLBgk2NFPrOACbSon2KkD5rfTdiT71+rbrEW0sIsITqY7ln
	t7UvdMRznOe+dKlOiZFaamR9aMurNsqCLyRtptS1Zcx60yXGiRRXGO0xTf106ZeSbpx2l7QLxa4
	2kyBfKnrZ87sT769l05HQDgKwP3JFPrXFa/bBYjLXlTgVRU64mMrsiOOME20dnhnCMOivOpaLBi
	CXamR0avsxAKv98p3COMiFKFxDCp3J1J4IQKWDo7lk3DNF4WfAUWuMn4+TS4SjQcOpSIetlFmZV
	XOAt5O7FaTY4H5bNKq6OpNnLBG25O++JjlK9oRSx0n13Pn7kPiOIBDaJXG1gCILMWDGup72VPT/
	yddSe4hD6fQGG17R7mH6yNX/mXglzTXZa9MYa/uAKFE5SSD2BDXuygAkZnaieFHoNN5Cp8kITYr
	ywadaXcqNCSvYJoPlr8jAZvHy4cWfVf9rzO0oR74qlrSQqVzomf/nB2D/c0/SC7k06MgTTKYp9c
	nGtZj1IUNt8dc9l27L9Ps=
X-Received: by 2002:a05:7300:80d5:b0:386:548e:e533 with SMTP id 5a478bee46e88-38b278b7c7emr36143857eec.18.1798624147085;
        Wed, 30 Dec 2026 01:49:07 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:06 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] iio: imu: kmx61: fix runtime PM deadlock and reference leaks
Date: Wed, 30 Dec 2026 06:48:53 -0300
Message-ID: <20261230094856.66025-1-grondon@gmail.com>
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
Content-Transfer-Encoding: 8bit

Patch 1 fixes a deadlock between runtime suspend and resume. Patch 2 fixes
the event enable race Maxwell sent a fix for in May [1]. Patch 3 fixes the
reference leak Jonathan suspected while reviewing it.

As asked in that thread, this was tested with emulation, as I do not have
the hardware. The driver from mainline was run in QEMU on a v7.4 kernel,
with the new default_trigger assignment replaced by its v7.4 equivalent,
on top of an emulated SMBus that takes 300 us per transfer, and with a
simulated interrupt. The autosuspend delay was lowered to 10 ms to hit the
window in patch 1 often.

                                         before      after
  deadlock, reading accel and magn       4/4 boots   0/4 boots
  leaked references, racing enables      100/100     0/100
  usage count left after event and
  any-motion trigger, all four orders    1           0

With patch 1 applied, each of the 4 boots completed 1200 reads and the
device suspended at the end. Without it they hang on the second read:

  task init:
    rpm_resume
    __pm_runtime_resume
    kmx61_set_power_state
    kmx61_read_raw                 <- holds data->lock

  workqueue pm, pm_runtime_work:
    mutex_lock_nested              <- waits for data->lock
    kmx61_runtime_suspend
    rpm_suspend

The same race and leak in kxcjk-1013 and bmg160 are handled separately,
the leak in [2].

[1] https://lore.kernel.org/r/20260513013638.147606-1-m32285159@gmail.com
[2] https://lore.kernel.org/r/20261230092615.60433-1-grondon@gmail.com

Gabriel Rondon (3):
  iio: imu: kmx61: fix deadlock between runtime suspend and resume
  iio: imu: kmx61: take the lock before checking ev_enable_state
  iio: imu: kmx61: fix runtime PM leak when event and trigger overlap

 drivers/iio/imu/kmx61.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

-- 
2.56.1


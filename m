Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511793;
	b=x4wKaHz1FQQv8//+pQ5IetK/Y9xxiwQ798Wdbm3HUve3U1fF5tqwrCGOi0M14WaOBIy0
	 HWTUaqTgvejRB0dKm3bCAL48j4OGt0n4vVdvRAVf1Lo0bsmyUssaSwb+rW5BC7s9E/jI1
	 oqqa02kG+3B5l+vfJBc8/shDJ5mDRiaWdtRaCBeAx0WC3pr1Kp+ieGd1Ke5m+NIBKjd5y
	 vvHolkcK8REdqV7ko1VB/xxOZy/nedPAtH8BXSV2vnQoEOYngC/u1TM62UYrjPLPUZKbz
	 Si2KIIC6pVBk1hqQ99q5bqKUgF4ifVlmj9InmUqeVerzzGtbUEzKTlvjw0QlU1wZveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QPSHwN5Et1hXg5WPgjjTvCixC7SAyy9cVjmBSuVPWfs=;
	b=gQstmVqMLiKFfl5/F9e+mt+mA8P2T553u3XIMC2aVNHByoeqZDT3cPDOf448ohk6Tx56
	 Qa+2c2TItjguMDQs4ZbUYHtrR5mKW51oyX9Wmb5Yk+wcWBmYUj2Hmf1+d9x0QzJOMSbxj
	 nJRWF0PIy0oU6yeKPluydBwhQ6ZE62EXIl8OTe70BaWOB56zqvMuufZs+Gbs2CyreEhSh
	 bcjyXNzQCUiQ5dUEoiA9grP8h7uwrCoDYp96dcsn4WTzUfDtVO5BS++RMcaphDWu9M76r
	 On/7MbvHkODh7pP8sJKUjBSCvEJhLXD12EuRP7Uvo93bJ134/CVDzBuSDyjnDBK0Vpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RmkHOQ/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9565606A32C;
	Thu, 17 Dec 2026 12:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmkHOQ/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24081F01568;
	Thu, 17 Dec 2026 12:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511793;
	bh=QPSHwN5Et1hXg5WPgjjTvCixC7SAyy9cVjmBSuVPWfs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RmkHOQ/1Wnikx9cZ6nbg5DxgDjrjiRiwEM+FOl2Fxv0KDQmZuLX81qYC3mZ+RT3UY
	 m2Dbg/+yGlAmBsFjF3Gzv4j05X0pRNQCOB3pkubud4RgP2KlJNPuyWcK09HXPwGF4N
	 iXujXnhOevxIiAPZ+xKP/HB6NP79NXzAUpIrKVu45yw/FmaUnjRSwSNm/3NJoS51FF
	 Y8VTUIc1OduuZUdnDGpRXEh9+IjlZ7Yhnke10X2XRwFCOjiZd/yDni2hKZPi0ZyUTY
	 DfzbfcXHzR0fzRy2JOHvBVHlF1t4iEXuOdS0VtMisr6s6LNCDs3lRTZNp7I7LsRTpy
	 RrhNICMZybYeA==
Message-ID: <sashiko-outbox-275257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 12:49:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clocksource/sg2042: post-SMP sched_clock_register() can corrupt
  epoch_ns
- [High] clocksource/sg2042: sleep-in-atomic via sched_clock_register()
  in probe
- [Medium] clocksource/sg2042: missing single-instance guard on
  sg2042_timer_base
- [Medium] clocksource/sg2042: post-SMP sched_clock_register() races
  with poll timer
--

commit ee2f465270d780b3dbc3af48df246fb4b5c6ff5a
Author: Han Gao <gaohan@iscas.ac.cn>

clocksource/drivers/sg2042: Add the SG2042 shared timer driver

This commit adds a platform driver for the Sophgo SG2042 DesignWare APB
timer, registering it as a high-rating clocksource and sched_clock so both
sockets share a single timekeeping counter.

> diff --git a/drivers/clocksource/timer-sg2042.c b/drivers/clocksource/tim=
er-sg2042.c
> new file mode 100644
> index 0000000000000..8a3324916761f
> --- /dev/null
> +++ b/drivers/clocksource/timer-sg2042.c
> @@ -0,0 +1,93 @@

[ ... ]

> +static void __iomem *sg2042_timer_base;
> +
> +/* The counter counts down. */
> +static u64 notrace sg2042_timer_sched_clock(void)
> +{
> +	return ~readl_relaxed(sg2042_timer_base + SG2042_TIMER_CURRENT_VALUE);
> +}

[ ... ]

> +	cs =3D dw_apb_clocksource_init(SG2042_TIMER_RATING, "sg2042-timer", bas=
e, rate);
> +	if (!cs)
> +		return -ENOMEM;
> +
> +	dw_apb_clocksource_start(cs);
> +
> +	ret =3D clocksource_register_hz(&cs->cs, rate);
> +	if (ret) {
> +		kfree(cs);
> +		return ret;
> +	}
> +
> +	sg2042_timer_base =3D base;

[Severity: Medium]
Can a second enabled sophgo,sg2042-timer node overwrite sg2042_timer_base
while sg2042_timer_sched_clock() is reading it on other CPUs?

sg2042-dual.dtsi already defines two sophgo,sg2042-timer nodes, and
sg2042_timer_probe() has no single-instance guard.  If a second node is
enabled, probe registers a duplicate sg2042-timer clocksource and overwrites
sg2042_timer_base before sched_clock_register() runs.

That races with lockless readers and makes sched_clock_register() read the
newly reset second counter against the first timer's epoch_cyc, corrupting
rd.epoch_ns (or leaving the new base with the first timer's scaling if
cd.rate > rate).  Guarding probe to a single instance would prevent this.

> +	sched_clock_register(sg2042_timer_sched_clock, 32, rate);

[Severity: High]
Does calling sched_clock_register() from sg2042_timer_probe() sleep with
interrupts disabled?

Because sg2042_timer_driver probes after system_state reaches
SYSTEM_SCHEDULING, and SG2042 runs the timer at 50 MHz, sched_clock_registe=
r()
runs this path under local_irq_save() when CONFIG_IRQ_TIME_ACCOUNTING is
enabled:

  sched_clock_register()
    local_irq_save()
    enable_sched_clock_irqtime()
      static_branch_enable(&sched_clock_irqtime)
        static_key_enable()
          cpus_read_lock() -> percpu_down_read_internal() -> might_sleep()

This triggers a sleeping-in-invalid-context bug under
CONFIG_DEBUG_ATOMIC_SLEEP and can schedule in atomic context if
cpu_hotplug_lock is contended.  enable_sched_clock_irqtime() would need to
run after local_irq_restore() in sched_clock_register().

[Severity: Medium]
Can calling sched_clock_register() after SMP bringup race with
sched_clock_poll() on another CPU?

generic_sched_clock_init() starts sched_clock_timer before smp_init(), and
deferred probing on the tristate clk-sg2042-clkgen driver can push probe in=
to
runtime.  sched_clock_register() only disables local IRQs without cancelling
sched_clock_timer or serializing writers:

CPU0                              CPU1
sg2042_timer_probe()              <hardirq> sched_clock_poll()
  sched_clock_register()            update_sched_clock()
    local_irq_save()                  rd =3D cd.read_data[0]
    cd.actual_read_sched_clock =3D
      sg2042_timer_sched_clock
    update_clock_read_data(&rd)       cyc =3D cd.actual_read_sched_clock()
      raw_write_seqcount_latch()      update_clock_read_data(&rd)
                                        raw_write_seqcount_latch()
                                          <-- unsynchronized sequence++

raw_write_seqcount_latch() performs a non-atomic sequence++ and requires
external writer serialization.  Concurrent updates can leave cd.seq odd or
overwrite the new 32-bit sched_clock data with stale 64-bit riscv_sched_clo=
ck
parameters and a corrupted epoch_ns.

[ ... ]

> +builtin_platform_driver(sg2042_timer_driver);

[Severity: High]
Can probing this driver via builtin_platform_driver() corrupt rd.epoch_ns on
dual-socket systems?

builtin_platform_driver() runs at device_initcall time after smp_init() and
sched_init_smp() have brought up socket 1, leaving both sockets on
unsynchronized ACLINT MTIMERs during boot (and until module load if the
tristate SG2042 clock drivers are modules).

If sg2042_timer_probe() runs unpinned on socket 1, sched_clock_register()
reads socket 1's MTIMER and subtracts socket 0's rd.epoch_cyc with a 64-bit
mask and no backward-jump clamp.  When socket 1's MTIMER is behind, that
underflows and overflows cyc_to_ns(), permanently corrupting rd.epoch_ns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sg2042-pis=
ces-v1-0-f0466c2bda53@iscas.ac.cn?part=3D3

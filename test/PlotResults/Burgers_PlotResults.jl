include("PlotResults.jl")

function fbResPlot(StudyCase::String; SaveFig::Bool=false, w::Float64=8.1, h::Float64=7.5)

    #Residual vs iters

    SCvv1   =   NaN
    
    ## CC sen

    if StudyCase == "am20" #epsilon=1e-4, m=20

        SCvv1   =   [[6001,6004,6007,6010]]

    elseif StudyCase == "am100" #epsilon=1e-4, m=100

        SCvv1   =   [[6002,6005,6008,6011]]

    elseif StudyCase == "am400" #epsilon=1e-4, m=400

        SCvv1   =   [[6003,6006,6009,6012]]

    elseif StudyCase == "bm20" #epsilon=1e+2, m=20

        SCvv1   =   [[6101,6104,6107,6110]]

    elseif StudyCase == "bm100" #epsilon=1e+2, m=100

        SCvv1   =   [[6102,6105,6108,6111]]

    elseif StudyCase == "bm400" #epsilon=1e+2, m=400

        SCvv1   =   [[6103,6106,6109,6112]]
        
    # CC cos
    
    elseif StudyCase == "cm20" #epsilon=1e-4, m=20

        SCvv1   =   [[6201,6204,6207,6210]]

    elseif StudyCase == "cm100" #epsilon=1e-4, m=100

        SCvv1   =   [[6202,6205,6208,6211]]

    elseif StudyCase == "cm400" #epsilon=1e-4, m=400

        SCvv1   =   [[6203,6206,6209,6212]]

    elseif StudyCase == "dm20" #epsilon=1e+2, m=20

        SCvv1   =   [[6301,6304,6307,6310]]
#         SCvv1   =   [[6301]]

    elseif StudyCase == "dm100" #epsilon=1e+2, m=100

        SCvv1   =   [[6302,6305,6308,6311]]

    elseif StudyCase == "dm400" #epsilon=1e+2, m=400

        SCvv1   =   [[6303,6306,6309,6312]]

    else

        println("The case ", StudyCase, " does not exist.")

        return


    end

        fvv1 = Vector{Vector{Float64}}()

        for ii=1:length(SCvv1[1])
            aux = GetVbles(SCvv1[1][ii], ["fnorms"])
            push!(fvv1, aux[1])
        end
        

        vviter = Vector{Vector{Int}}()

        for ii=1:length(fvv1)
            push!(vviter, collect(0:length(fvv1[ii])-1))
        end

        PyPlotFigure(
            w       = w,
            h       = h,
            bottom  = 1.1,
            top     = 0.7,
            left    = 1.8,
            right   = 0.4
            )
        colorv                      = PyPlotColors("jet2", length(SCvv1[1]))
        labels                      = ["II-L", "II-R", "I-L", "I-R"]
        for ii=1:length(SCvv1[1])
            semilogy(vviter[ii], fvv1[ii], color=colorv[ii], linewidth=1.2, linestyle="solid", marker="none",label=labels[ii])
        end
        legend()
        ax = gca()

        for label in ax.get_xticklabels(which="minor")
            if occursin("6", label.get_text())
                label.set_visible(false)
            end
        end
        ylabel(latexstring("\\Vert\\mathbf{f}^k\\Vert"))
        ylim(1e-16, 1e0)
#     ylim(1e-14, 1e10)
        xlabel(latexstring("k"))
        tick_params(axis="both", which="both", labelsize=7.0)
        grid("on")
        
        if StudyCase == "am20" || StudyCase == "bm20" || StudyCase == "cm20" || StudyCase == "dm20"

            title(latexstring("m = 20"))

        elseif StudyCase == "am100" || StudyCase == "bm100" || StudyCase == "cm100" || StudyCase == "dm100"

            title(latexstring("m = 100"))

        elseif StudyCase == "am400" || StudyCase == "bm400" || StudyCase == "cm400" || StudyCase == "dm400"

            title(latexstring("m = \\infty"))

        end
        
        if SaveFig
            savefig("$(FigUbi)SC$(StudyCase)_f.png", dpi=800, pad_inches=0)
        end

end

function gbResPlot(StudyCase::String; SaveFig::Bool=false, w::Float64=8.1, h::Float64=7.5)

    #Preconditioned residual vs iters

    SCvv1   =   NaN
    
    ## CC sen

    if StudyCase == "am20" #epsilon=1e-4, m=20

        SCvv1   =   [[6001,6004,6007,6010]]

    elseif StudyCase == "am100" #epsilon=1e-4, m=100

        SCvv1   =   [[6002,6005,6008,6011]]

    elseif StudyCase == "am400" #epsilon=1e-4, m=400

        SCvv1   =   [[6003,6006,6009,6012]]

    elseif StudyCase == "bm20" #epsilon=1e+2, m=20

        SCvv1   =   [[6101,6104,6107,6110]]

    elseif StudyCase == "bm100" #epsilon=1e+2, m=100

        SCvv1   =   [[6102,6105,6108,6111]]

    elseif StudyCase == "bm400" #epsilon=1e+2, m=400

        SCvv1   =   [[6103,6106,6109,6112]]
        
    ## CC cos
        
    elseif StudyCase == "cm20" #epsilon=1e-4, m=20

        SCvv1   =   [[6201,6204,6207,6210]]

    elseif StudyCase == "cm100" #epsilon=1e-4, m=100

        SCvv1   =   [[6202,6205,6208,6211]]

    elseif StudyCase == "cm400" #epsilon=1e-4, m=400

        SCvv1   =   [[6203,6206,6209,6212]]

    elseif StudyCase == "dm20" #epsilon=1e+2, m=20

        SCvv1   =   [[6301,6304,6307,6310]]

    elseif StudyCase == "dm100" #epsilon=1e+2, m=100

        SCvv1   =   [[6302,6305,6308,6311]]

    elseif StudyCase == "dm400" #epsilon=1e+2, m=400

        SCvv1   =   [[6303,6306,6309,6312]]


    else

        println("The case ", StudyCase, " does not exist.")

        return


    end

        gvv1 = Vector{Vector{Float64}}()

        for ii=1:length(SCvv1[1])
            aux = GetVbles(SCvv1[1][ii], ["gnorms"])
            push!(gvv1, aux[1])
        end

        vviter = Vector{Vector{Int}}()

        for ii=1:length(gvv1)
            push!(vviter, collect(0:length(gvv1[ii])-1))
        end

        PyPlotFigure(
            w       = w,
            h       = h,
            bottom  = 1.1,
            top     = 0.7,
            left    = 1.8,
            right   = 0.4
            )
        colorv                      = PyPlotColors("jet2", length(SCvv1[1]))
        labels                      = ["II-L", "II-R", "I-L", "I-R"]
        for ii=1:length(SCvv1[1])
            semilogy(vviter[ii], gvv1[ii], color=colorv[ii], linewidth=1.2, linestyle="solid", marker="none",label=labels[ii])
        end
        legend()
        ax = gca()

        for label in ax.get_xticklabels(which="minor")
            if occursin("6", label.get_text())
                label.set_visible(false)
            end
        end
        ylabel(latexstring("\\Vert\\mathbf{g}^k\\Vert"))
        ylim(1e-14, 1e10)
        xlabel(latexstring("k"))
        tick_params(axis="both", which="both", labelsize=7.0)
        grid("on")
        if StudyCase == "am20" || StudyCase == "bm20" || StudyCase == "cm20" || StudyCase == "dm20"

            title(latexstring("m = 20"))

        elseif StudyCase == "am100" || StudyCase == "bm100" || StudyCase == "cm100" || StudyCase == "dm100"

            title(latexstring("m = 100"))

        elseif StudyCase == "am400" || StudyCase == "bm400" || StudyCase == "cm400" || StudyCase == "dm400"

            title(latexstring("m = \\infty"))

        end
        if SaveFig
            savefig("$(FigUbi)SC$(StudyCase)_g.png", dpi=800, pad_inches=0)
        end

end

function errsbPlot(StudyCase::String; SaveFig::Bool=false, w::Float64=8.1, h::Float64=7.5)

    #u-u_exact vs nIters

    SCvv1   =   NaN
    
    ## CC sen

    if StudyCase == "am20" #epsilon=1e-4, m=20

        SCvv1   =   [[6001,6004,6007,6010]]

    elseif StudyCase == "am100" #epsilon=1e-4, m=100

        SCvv1   =   [[6002,6005,6008,6011]]

    elseif StudyCase == "am400" #epsilon=1e-4, m=400

        SCvv1   =   [[6003,6006,6009,6012]]

    elseif StudyCase == "bm20" #epsilon=1e+2, m=20

        SCvv1   =   [[6101,6104,6107,6110]]

    elseif StudyCase == "bm100" #epsilon=1e+2, m=100

        SCvv1   =   [[6102,6105,6108,6111]]

    elseif StudyCase == "bm400" #epsilon=1e+2, m=400

        SCvv1   =   [[6103,6106,6109,6112]]
        
        
    ## CC cos
        
    elseif StudyCase == "cm20" #epsilon=1e-4, m=20

        SCvv1   =   [[6201,6204,6207,6210]]

    elseif StudyCase == "cm100" #epsilon=1e-4, m=100

        SCvv1   =   [[6202,6205,6208,6211]]

    elseif StudyCase == "cm400" #epsilon=1e-4, m=400

        SCvv1   =   [[6203,6206,6209,6212]]

    elseif StudyCase == "dm20" #epsilon=1e+2, m=20

        SCvv1   =   [[6301,6304,6307,6310]]

    elseif StudyCase == "dm100" #epsilon=1e+2, m=100

        SCvv1   =   [[6302,6305,6308,6311]]

    elseif StudyCase == "dm400" #epsilon=1e+2, m=400

        SCvv1   =   [[6303,6306,6309,6312]]

    else

        println("The case ", StudyCase, " does not exist.")

        return


    end

    errsvv1 = Vector{Vector{Float64}}()

    for ii=1:length(SCvv1[1])
        aux = GetVbles(SCvv1[1][ii], ["errs"])
        push!(errsvv1, aux[1])
    end

    vviter = Vector{Vector{Int}}()

    for ii=1:length(errsvv1)
        push!(vviter, collect(0:length(errsvv1[ii])-1))
    end

    PyPlotFigure(
        w       = w,
        h       = h,
        bottom  = 1.1,
        top     = 0.7,
        left    = 1.8,
        right   = 0.4
        )
    colorv                      = PyPlotColors("jet2", length(SCvv1[1]))
    labels                      = ["II-L", "II-R", "I-L", "I-R"]
    for ii=1:length(SCvv1[1])
        semilogy(vviter[ii], errsvv1[ii], color=colorv[ii], linewidth=1.2, linestyle="solid", marker="none",label=labels[ii])    
    end
    legend()
    ax = gca()

    for label in ax.get_xticklabels(which="minor")
        if occursin("6", label.get_text())
            label.set_visible(false)
        end
    end
    ylabel(latexstring("\\Vert \\mathbf{x}-\\mathbf{x^{ex}} \\Vert"))
#     ylim(1e-14, 1e10)
    ylim(1e-14, 1e0)
    xlabel(latexstring("k"))
    tick_params(axis="both", which="both", labelsize=7.0)
    grid("on")
    if StudyCase == "am20" || StudyCase == "bm20" || StudyCase == "cm20" || StudyCase == "dm20"

            title(latexstring("m = 20"))

        elseif StudyCase == "am100" || StudyCase == "bm100" || StudyCase == "cm100" || StudyCase == "dm100"

            title(latexstring("m = 100"))

        elseif StudyCase == "am400" || StudyCase == "bm400" || StudyCase == "cm400" || StudyCase == "dm400"

            title(latexstring("m = \\infty"))

        end
    if SaveFig
        savefig("$(FigUbi)SC$(StudyCase)_err.png", dpi=800, pad_inches=0)
    end

end
